const express = require('express');
const cors = require('cors');
const pool = require('./database');
const path = require('path');
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');

const PORT = process.env.PORT || 8080;

const SECRET_KEY = 'sd23fpsd4dqaa43vgr53sdf45';

const app = express();

app.use(cors());
app.use(express.json());

const frontendPath = path.join(__dirname, '..', 'frontend');

app.use(express.static(frontendPath));

app.get('/', (req, res) => {
    res.sendFile(path.join(frontendPath, 'index.html'));
});

app.get('/api/muscles', async (req, res) => {
    try {
        const data = await pool.query('SELECT * FROM tb_muscle_groups ORDER BY id_m_g');

        res.json(data.rows);
    } 
    catch (ex) {
        console.error(ex.message);

        res.status(500).send('Ошибка сервера');
    }
});

app.get('/api/exercises/all', async (req, res) => {
  try {
    const allEx = await pool.query('SELECT id_ex, name_ex FROM tb_exercises ORDER BY name_ex');

    res.json(allEx.rows);
  }
  catch (ex) {
    console.error(ex.message);

    res.status(500).send('Ошибка сервера');
  }
});

app.get('/api/exercises/:muscleId', async (req, res) => {
    try {
        const { muscleId } = req.params;

        const data = await pool.query(
            'SELECT id_ex, name_ex FROM tb_exercises WHERE id_m_g = $1 ORDER BY name_ex', 
            [muscleId]
        );

        res.json(data.rows);
    } 
    catch (ex) {
        console.error(ex.message);

        res.status(500).send('Ошибка сервера');
    }
});

app.get('/api/exercise/:id', async (req, res) => {
    try {
        const { id } = req.params;

        const data = await pool.query(
            'SELECT id_ex, name_ex, technique, id_m_g FROM tb_exercises WHERE id_ex = $1', 
            [id]
        );

        if (data.rows.length === 0) {
            return res.status(404).json({ message: 'Упражнение не найдено' });
        }

        res.json(data.rows[0]);
    } 
    catch (ex) {
        console.error(ex.message);

        res.status(500).send('Ошибка сервера');
    }
});

app.post('/api/auth/register', async (req, res) => {
    try {
      const { name_user, password } = req.body;

      if (!password || password.length < 8) {
          return res.status(400).json({ message: 'Пароль должен содержать не менее 8 символов' });
      }

      const doesExist = await pool.query('SELECT * FROM tb_user WHERE name_user = $1', [name_user]);
      
      if (doesExist.rows.length > 0) {
            return res.status(400).json({ message: 'Пользователь с таким именем уже существует' });
      }

      const salt = await bcrypt.genSalt(12);

      const resulted = await bcrypt.hash(password, salt);

      const user = await pool.query(
        'INSERT INTO tb_user (name_user, password) VALUES ($1, $2) RETURNING *',
        [name_user, resulted]
      );

      const token = jwt.sign({ id: user.rows[0].id_user }, SECRET_KEY, { expiresIn: '1h' });

      res.json({ token, user: user.rows[0] });
    }
    catch (ex) {
      console.error(ex.message);

      res.status(500).send('Ошибка сервера');
    }
});

app.post('/api/auth/login', async (req, res) => {
    try {
        const { name_user, password } = req.body;

        const user = await pool.query('SELECT * FROM tb_user WHERE name_user = $1', [name_user]);

        if (user.rows.length === 0) {
            return res.status(400).json({ message: 'Неверный логин или пароль' });
        }

        const isValid = await bcrypt.compare(password, user.rows[0].password);

        if (!isValid) {
            return res.status(400).json({ message: 'Неверный логин или пароль' });
        }

        const token = jwt.sign({ id: user.rows[0].id_user }, SECRET_KEY, { expiresIn: '1h' });

        res.json({ token, user: user.rows[0] });
    }
    catch (ex) {
        console.error(ex.message);

        res.status(500).send('Ошибка сервера');
    }
});

app.post('/api/favorites/exercise', tokenCheck, async (req, res) => {
  try {
    const { exercise_id, comment } = req.body;

    const user_id = req.user.id;

    const checkEx = await pool.query(
      'SELECT * FROM tb_favorite_exercises WHERE id_user = $1 AND id_ex = $2',
      [user_id, exercise_id]
    );

    if (checkEx.rows.length > 0) {
      return res.status(400).json({ message: 'Уже добавлено в избранное' });
    }

    await pool.query(
      'INSERT INTO tb_favorite_exercises (id_ex, id_user, comment) VALUES ($1, $2, $3)',
      [exercise_id, user_id, comment || '']
    );

    res.json({ message: 'Успешно добавлено в избранное!' });
  }
  catch (ex) {
    console.error(ex.message);

    res.status(500).send('Ошибка сервера');
  }
});

app.get('/api/favorites/exercises', tokenCheck, async (req, res) => {
  try {
    const user_id = req.user.id;

    const exList = await pool.query(
      `SELECT tb_favorite_exercises.id_ex, tb_favorite_exercises.comment, tb_exercises.name_ex 
        FROM tb_favorite_exercises
        JOIN tb_exercises ON tb_favorite_exercises.id_ex = tb_exercises.id_ex
        WHERE tb_favorite_exercises.id_user = $1`,
      [user_id]
    );

    res.json(exList.rows);
  }
  catch (ex) {
    console.error(ex.message);

    res.status(500).send('Ошибка сервера');
  }
});

app.delete('/api/favorites/exercise/:id', tokenCheck, async (req, res) => {
  try {
    const { id } = req.params;

    const user_id = req.user.id;

    await pool.query(
      'DELETE FROM tb_favorite_exercises WHERE id_user = $1 AND id_ex = $2',
      [user_id, id]
    );

    res.json({ message: 'Успешно удалено из избранного!' });
  }
  catch (ex) {
    console.error(ex.message);

    res.status(500).send('Ошибка сервера');
  }
});

function tokenCheck(req, res, next) {
  const aHeader = req.headers['authorization'];

  const token = aHeader && aHeader.split(' ')[1];

  if (!token) {
    return res.sendStatus(401);
  }

  jwt.verify(token, SECRET_KEY, (ex, user) => {
    if (ex) {
      return res.sendStatus(403);
    }

    req.user = user;

    next();
  });
}

app.get('/api/records', async (req, res) => {
  try {
    const records = await pool.query(
      `SELECT tb_records.result, tb_exercises.name_ex, tb_user.name_user 
       FROM tb_records
       JOIN tb_exercises ON tb_records.id_ex = tb_exercises.id_ex
       JOIN tb_user ON tb_records.id_user = tb_user.id_user
       ORDER BY tb_exercises.name_ex ASC`
    );

    res.json(records.rows);
  }
  catch (ex) {
    console.error(ex.message);

    res.status(500).send('Ошибка сервера');
  }
});

app.post('/api/records', tokenCheck, async(req, res) => {
  try {
    const {exercise_name, result} = req.body;

    const user_id = req.user.id;

    const isEx = await pool.query(
      'SELECT id_ex FROM tb_exercises WHERE LOWER(name_ex) = LOWER($1)',
      [exercise_name]
    );

    if (isEx.rows.length == 0) {
      return res.status(404).json({ message: 'Упражнение не найдено!' });
    }

    const ex_id = isEx.rows[0].id_ex;

    const newResult = parseFloat(result);

    const currRec = await pool.query(
      'SELECT * FROM tb_records WHERE id_ex = $1 LIMIT 1',
      [ex_id]
    );

    if (currRec.rows.length > 0) {
      const oldRes = parseFloat(currRec.rows[0].result);

      if (newResult <= oldRes) {
        return res.status(400).json({ message: `Результат (${newResult}) не превышает текущий рекорд (${oldRes})!` });
      }

      await pool.query(
        'UPDATE tb_records SET id_user = $1, result = $2 WHERE id_ex = $3',
        [user_id, newResult, ex_id]
      );

      res.json({ message: 'Новый рекорд установлен!' });
    }
    else {
      await pool.query(
        'INSERT INTO tb_records (id_user, id_ex, result) VALUES ($1, $2, $3)',
        [user_id, ex_id, newResult]
      );

      res.json({ message: 'Новый рекорд установлен!' });
    }
  }
  catch (ex) {
    console.error(ex.message);

    res.status(500).send('Ошибка сервера');
  }
});

app.post('/api/feedback', async (req, res) => {
  try {
    const { name, email, message } = req.body;

    if (!name || !email || !message) {
      return res.status(400).json({ message: 'Заполнены не все поля!' });
    }

    await pool.query(
      'INSERT INTO tb_feedback (name_user, email, message) VALUES ($1, $2, $3)',
      [name, email, message]
    );

    res.json({ message: 'Сообщение отправлено!' });
  }
  catch (ex) {
    console.error(ex.message);

    res.status(500).send('Ошибка сервера');
  }
});

app.post('/api/workouts', tokenCheck, async (req, res) => {
  const client = await pool.connect();

  try {
    await client.query('BEGIN');

    const { name, exercises } = req.body;

    const user_id = req.user.id;

    const newWorkout = await client.query(
      'INSERT INTO tb_workouts (name_workout) VALUES ($1) RETURNING id_workout',
      [name]
    );

    const workoutId = newWorkout.rows[0].id_workout;

    for (const e of exercises) {
      await client.query(
        'INSERT INTO tb_workout_exercises (id_workout, id_ex, sets, reps) VALUES ($1, $2, $3, $4)',
        [workoutId, e.id_ex, e.sets || 0, e.reps || 0]
      );
    }

    const comment = req.body.comment || '';

    await client.query(
      'INSERT INTO tb_favorite_workouts (id_user, id_workout, comment) VALUES ($1, $2, $3)',
      [user_id, workoutId, comment]
    );

    await client.query('COMMIT');

    res.json({ message: 'Тренировка успешно добавлена в избранное!', id: workoutId });
  }
  catch (ex) {
    await client.query('ROLLBACK');

    console.error(ex.message);

    res.status(500).send('Ошибка сохранения тренировки!');
  }
  finally {
    client.release();
  }
});

app.get('/api/workouts', tokenCheck, async (req, res) => {
  try {
    const user_id = req.user.id;

    const result = await pool.query(
      `SELECT tb_favorite_workouts.id_workout, tb_workouts.name_workout, tb_favorite_workouts.comment 
       FROM tb_favorite_workouts
       JOIN tb_workouts ON tb_favorite_workouts.id_workout = tb_workouts.id_workout
       WHERE tb_favorite_workouts.id_user = $1`,
      [user_id]
    )

    res.json(result.rows);
  }
  catch (ex) {
    console.error(ex.message);

    res.status(500).send('Ошибка сервера');
  }
});

app.get('/api/workouts/:id', tokenCheck, async (req, res) => {
  try {
    const { id } = req.params;
    const user_id = req.user.id;

    const doesBelong = await pool.query(
      'SELECT * FROM tb_favorite_workouts WHERE id_user = $1 AND id_workout = $2',
      [user_id, id]
    );

    if (doesBelong.rows.length == 0) {
      return res.status(403).json({ message: 'Тренировка не найдена' });
    }

    const info = await pool.query(
      'SELECT name_workout FROM tb_workouts WHERE id_workout = $1',
      [id]
    );

    const fullData = await pool.query(
       `SELECT tb_workout_exercises.id_ex, tb_exercises.name_ex, tb_workout_exercises.sets, tb_workout_exercises.reps 
       FROM tb_workout_exercises
       JOIN tb_exercises ON tb_workout_exercises.id_ex = tb_exercises.id_ex
       WHERE tb_workout_exercises.id_workout = $1
       ORDER BY tb_workout_exercises.id_we`,
       [id]
    );

    res.json({ name: info.rows[0].name_workout, exercises: fullData.rows });
  }
  catch (ex) {
    console.error(ex.message);

    res.status(500).send('Ошибка сервера');
  }
});

app.delete('/api/workouts/:id', tokenCheck, async (req, res) => {
  try {
    const { id } = req.params;

    const user_id = req.user.id;

    await pool.query(
      'DELETE FROM tb_favorite_workouts WHERE id_user = $1 AND id_workout = $2',
      [user_id, id]
    );

    res.json({ message: 'Тренировка успешно удалена из избранного!' });
  }
  catch (ex) {
    console.error(ex.message);

    res.status(500).send('Ошибка сервера');
  }
});

app.listen(PORT, () => {
  console.log(`Сервер запущен на http://localhost:${PORT}`);
});