const muscleList = {
    1: { top: '35%', left: '23%' }, 
    2: { top: '30%', left: '75%' },
    3: { top: '55%', left: '27%' },
    4: { top: '27%', left: '12%' },
    5: { top: '25%', left: '23%' },
    6: { top: '18%', left: '13%' } 
}

let currMuscle = null;

let toEdit = null;

let currExId = null;

document.addEventListener('DOMContentLoaded', () => {
    loadMuscles();
    authInt();

    const loginButton = document.getElementById('login-button');
    const registerButton = document.getElementById('register-button');

    if (loginButton) {
        loginButton.onclick = () => authProcess(true);
    }

    if (registerButton) {
        registerButton.onclick = () => authProcess(false);
    }
});

function changePage(exactPage) {
    const pages = document.querySelectorAll('.page');

    pages.forEach(page => {
        page.classList.remove('active-page');
    });

    const findPage = document.getElementById(exactPage);

    if (findPage) {
        findPage.classList.add('active-page');
    }
}

async function openExList(element) {
    const newWindow = document.getElementById('ex-window');

    const info = document.querySelector('.window-list');

    newWindow.style.display = 'flex';

    info.innerHTML = '';

    if (element) {
        toEdit = element;
    }
    else {
        toEdit = null;
    }

    try {
        const response = await fetch('http://localhost:8080/api/exercises/all');

        const data = await response.json();

        data.forEach(e => {
            const button = document.createElement('button');

            button.className = 'window-button';
            button.innerText = e.name_ex;
            button.onclick = () => selectExercise(e.id_ex, e.name_ex);

            info.appendChild(button);
        });
    }
    catch (ex) {
        console.error(ex);
    }
}

function closeWindow() {
    document.getElementById('ex-window').style.display = 'none';

    toEdit = null;
}

function addElement(exercise, name) {
    const tbody = document.querySelector('#constructor-page tbody');

    const newElement = document.createElement('tr');

    newElement.dataset.exId = exercise;

    newElement.innerHTML = `
        <td>
            ${name}
            <br>
            <button class = "edit-button" onclick = "openExList(this.closest('tr'))">Редактировать</button>
        </td>

        <td>
            <input type = "number" value = "4" class = "auth-input">
        </td>

        <td>
            <input type = "number" value = "12" class = "auth-input">
        </td>

        <td>
            <button class = "edit-button" onclick = "this.closest('tr').remove()">X</button>
        </td>
    `;

    tbody.appendChild(newElement);
}

function selectExercise(exercise, name) {
    if (toEdit) {
        const nameEx = toEdit.querySelector('td:first-child');

        const editButton = nameEx.querySelector('.edit-button');

        nameEx.innerHTML = `${name} <br>`;
        nameEx.appendChild(editButton);

        toEdit.dataset.exId = exercise;
    }
    else {
        addElement(exercise, name);
    }

    closeWindow();
}

async function loadMuscles() {
    try {
        const response = await fetch('http://localhost:8080/api/muscles');
        const muscles = await response.json();
        const mapProcess = document.querySelector('.map-processing');

        muscles.forEach(muscle => {
            const position = muscleList[muscle.id_m_g];

            if (position) {
                const muscleButton = document.createElement('button');

                muscleButton.className = 'muscle-button';
                muscleButton.style.top = position.top;
                muscleButton.style.left = position.left;

                muscleButton.onclick = () => showExList(muscle.id_m_g, muscle.name_m_g);
                
                mapProcess.appendChild(muscleButton);
            }
        });
    } 
    catch (ex) {
        console.error(ex);
    }
}

async function showExList(muscleId, muscleName) {
    currMuscle = muscleId;

    const headerEx = document.querySelector('#exercises-page h1');

    if (headerEx) {
        headerEx.innerText = `УПРАЖНЕНИЯ НА ${muscleName.toUpperCase()}`;
    }

    const exList = document.querySelector('#exercises-page .exercises-list');

    if (!exList) {
        return;
    }

    exList.innerHTML = '';

    try {
        const response = await fetch(`http://localhost:8080/api/exercises/${muscleId}`);
        const exercises = await response.json();

        exercises.forEach(ex => {
            const exButton = document.createElement('button');

            exButton.className = 'exercise-button';
            exButton.innerText = ex.name_ex;
            exButton.onclick = () => showTechnique(ex.id_ex);

            exList.appendChild(exButton);
        });

        changePage('exercises-page');
    } 
    catch (ex) {
        console.error(ex);
    }
}

async function showTechnique(exerciseId) {
    currExId = exerciseId;

    try {
        const response = await fetch(`http://localhost:8080/api/exercise/${exerciseId}`);
        const data = await response.json();

        const headerTech = document.querySelector('#technique-page h1');
        
        if (headerTech) {
            headerTech.innerText = data.name_ex.toUpperCase();
        }

        const description = document.querySelector('#technique-page .exercise-technique p');
        
        if (description) {
            description.innerText = data.technique;
        }

        changePage('technique-page');
    } 
    catch (ex) {
        console.error(ex);
    }
}

async function authProcess(isLogin) {
    const data = document.querySelectorAll('#auth-page .auth-input');

    const un = data[0].value;
    const pw = data[1].value;

    if (!un || !pw) {
        alert('Заполнены не все поля!');
        return;
    }

    if (!isLogin && pw.length < 8) {
        alert('Пароль должен содержать не менее 8 символов');
        return;
    }

    const url = isLogin ? 'http://localhost:8080/api/auth/login' : 'http://localhost:8080/api/auth/register';

    try {
        const response = await fetch(url, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ name_user: un, password: pw })
        });

        const info = await response.json();

        if (response.ok) {
            localStorage.setItem('token', info.token);
            localStorage.setItem('username', info.user.name_user);

            alert(isLogin ? 'Успешный вход!' : 'Успешная регистрация!');

            changePage('main-page');

            authInt();
        }
        else {
            alert(info.message || 'Ошибка!');
        }
    }
    catch (ex) {
        console.error(ex);
        alert("Ошибка соединения");
    }
}

function authInt() {
    const token = localStorage.getItem('token');
    const username = localStorage.getItem('username');

    const loginButtons = document.querySelectorAll('button[onclick = "changePage(\'auth-page\')"]');
    
    loginButtons.forEach(button => {
        if (token) {
            button.innerText = username ? `${username} (Выйти)` : 'Выйти';

            button.onclick = logout;
        }
        else {
            button.innerText = 'Вход';
            
            button.onclick = () => changePage('auth-page');
        }
    });
}

function logout() {
    localStorage.removeItem('token');
    localStorage.removeItem('username');

    location.reload();
}

async function makeAsFavorite() {
    if (!currExId) {
        alert('Не выбрано упражнение!');

        return;
    }

    const token = localStorage.getItem('token');

    if (!token) {
        alert('Необходима авторизация для этого действия!');

        changePage('auth-page');

        return;
    }

    const comment = prompt("Комментарий к упражнению (опционально):");

    if (comment === null)
    {
        return;
    }

    try {
        const response = await fetch('http://localhost:8080/api/favorites/exercise', { 
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
                'Authorization': `Bearer ${token}`
            },
            body: JSON.stringify({ exercise_id: currExId, comment: comment })
        })

        const info = await response.json();

        if (response.ok) {
            alert('Успешное добавление в избранное!');
        }
        else {
            alert(info.message || 'Не удалось добавить в избранное');
        }
    }
    catch (ex) {
        console.error(ex);

        alert('Ошибка соединения');
    }
}

async function loadFavoriteEx() {
    const token = localStorage.getItem('token');

    if (!token) {
        return;
    }

    const tbody = document.querySelector('#favorite-exercises-page tbody');

    if (!tbody) {
        return;
    }

    tbody.innerHTML = '';

    try {
        const response = await fetch('http://localhost:8080/api/favorites/exercises', {
            headers: { 'Authorization': `Bearer ${token}` }
        });

        const favorites = await response.json();

        favorites.forEach(item => {
            const tr = document.createElement('tr');

            tr.innerHTML = `
                <td>${item.name_ex}</td>
                <td>${item.comment || ''}</td>
                <td>
                    <button class = "edit-button" onclick = "removeFavoriteEx(${item.id_ex})">X</button>
                </td>
            `;

            tbody.appendChild(tr);
        });
    }
    catch (ex) {
        console.error(ex);

        alert('Не удалось загрузить избранное');
    }
}

async function removeFavoriteEx(exId) {
    const token = localStorage.getItem('token');

    if (!token) {
        return;
    }

    try {
        const response = await fetch(`http://localhost:8080/api/favorites/exercise/${exId}`, {
            method: 'DELETE',
            headers: { 'Authorization': `Bearer ${token}` }
        })

        if (response.ok) {
            loadFavoriteEx();
        }
    }
    catch (ex) {
        console.error(ex);
    }
}

async function loadRecords() {
    const tbody = document.querySelector('#records-body');

    if (!tbody) {
        return;
    }

    tbody.innerHTML = '';

    try {
        const response = await fetch('http://localhost:8080/api/records');

        const records = await response.json();

        records.forEach(record => {
            const tr = document.createElement('tr');
            
            tr.innerHTML = `
                <td>${record.name_ex}</td>
                <td>${record.result}</td>
                <td>${record.name_user}</td>
            `;

            tbody.appendChild(tr);
        });
    }
    catch (ex) {
        console.error(ex);
    }
}

async function setNewRecord() {
    const token = localStorage.getItem('token');

    if (!token) {
        alert('Необходима авторизация для этого действия!');

        changePage('auth-page');

        return;
    }

    const data = document.querySelectorAll('#records-page .set-record .auth-input');

    const nameEx = data[0].value;
    const newResult = data[1].value;

    if (!nameEx || !newResult) {
        alert('Заполнены не все поля!');

        return;
    }

    if (isNaN(newResult) || parseFloat(newResult) <= 0) {
        alert('Результат должен быть положительным числом!');

        return;
    }

    try {
        const response = await fetch('http://localhost:8080/api/records', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
                'Authorization': `Bearer ${token}`
            },
            body: JSON.stringify({exercise_name: nameEx, result: newResult})
        });

        const info = await response.json();

        if (response.ok) {
            alert(info.message);

            data.forEach(cleanData => cleanData.value = '');

            loadRecords();
        }
        else {
            alert(info.message || 'Ошибка');
        }
    }
    catch (ex) {
        console.error(ex);

        alert('Ошибка соединения');
    }
}

async function sendProblem() {
    const name = document.getElementById('name-problem').value;
    const email = document.getElementById('email-problem').value;
    const message = document.getElementById('message-problem').value;

    if (!name || !email || !message) {
        alert('Заполнены не все поля!');

        return;
    }

    try {
        const response = await fetch('http://localhost:8080/api/feedback', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ name, email, message })
        });

        const info = await response.json();

        if (response.ok) {
            alert('Сообщение отправлено! Мы свяжемся с Вами в ближайшее время.');

            document.getElementById('name-problem').value = '';
            document.getElementById('email-problem').value = '';
            document.getElementById('message-problem').value = '';
        }
        else {
            alert(info.message);
        }
    }
    catch (ex) {
        console.error(ex);

        alert('Ошибка отправки');
    }
}

async function saveWorkout() {
    const token = localStorage.getItem('token');

    if (!token) {
        alert('Необходима авторизация для этого действия!');

        changePage('auth-page');

        return;
    }

    const wName = document.querySelector('#constructor-page input[type="text"]');

    const name = wName.value.trim();

    if (!name) {
        alert('Не указано название тренировки');

        return;
    }

    const data = document.querySelectorAll('#constructor-page tbody tr');

    const exercises = [];

    let isValid = true;

    data.forEach(info => {
        const exId = info.dataset.exId;

        if (!exId) {
            return;
        }

        const sets = info.querySelector('td:nth-child(2) input').value;
        const reps = info.querySelector('td:nth-child(3) input').value;

        const areSets = parseFloat(sets);
        const areReps = parseFloat(reps);

        if (!Number.isInteger(areSets) || areSets <= 0 || !Number.isInteger(areReps) || areReps <= 0) {
            alert('Количества подходов и повторений должны быть целыми положительными числами!');

            isValid = false;

            return;
        }

        exercises.push({
            id_ex: parseInt(exId), 
            sets: areSets, 
            reps: areReps
        });
    });

    if (!isValid) {
        return;
    }

    if (exercises.length === 0) {
        alert('Тренировка должна содержать хотя бы 1 упражнение!');

        return;
    }

    const comment = prompt("Комментарий к тренировке (опционально):");

    if (comment == null) {
        return;
    }

    try {
        const response = await fetch('http://localhost:8080/api/workouts', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
                'Authorization': `Bearer ${token}`
            },
            body: JSON.stringify({ name, exercises, comment })
        });

        const inform = await response.json();

        if (response.ok) {
            alert('Успешное добавление тренировки в избранное!');

            wName.value = '';
        } 
        else {
            alert(inform.message || 'Не удалось добавить в избранное');
        }
    }
    catch (ex) {
        console.error(ex);

        alert("Ошибка соединения");
    }
}

async function loadFavoriteW() {
    const token = localStorage.getItem('token');

    if (!token) {
        return;
    }

    const tbody = document.querySelector('#favorite-workouts-page tbody');

    if (!tbody) {
        return;
    }

    tbody.innerHTML = '';

    try {
        const response = await fetch('http://localhost:8080/api/workouts', {
            headers: { 'Authorization': `Bearer ${token}` }
        });

        const data = await response.json();

        data.forEach(w => {
            const tr = document.createElement('tr');

            tr.innerHTML = `
                <td>
                    <a href = "#" class = "workout-link" onclick = "showWorkout(${w.id_workout}); return false;">
                        ${w.name_workout}
                    </a>
                </td>
                <td>${w.comment || ''}</td>
                <td>
                    <button class = "edit-button" onclick = "exportWorkout(${w.id_workout})">Экспорт</button>
                </td>
                <td>
                    <button class = "edit-button" onclick = "removeWorkout(${w.id_workout})">X</button>
                </td>
            `;

            tbody.appendChild(tr);
        });
    }
    catch (ex) {
        console.error(ex);
    }
}

async function removeWorkout(workoutId) {
    const token = localStorage.getItem('token');

    if (!token) {
        return;
    }

    try {
        const response = await fetch(`http://localhost:8080/api/workouts/${workoutId}`, {
            method: 'DELETE',
            headers: { 'Authorization': `Bearer ${token}` }
        });

        if (response.ok) {
            loadFavoriteW();
        } 
        else {
            alert('Не удалось удалить тренировку');
        }
    }
    catch (ex) {
        console.error(ex);
    }
}

async function showWorkout(workoutId) {
    const token = localStorage.getItem('token');

    if (!token) {
        return;
    }

    try {
        const response = await fetch(`http://localhost:8080/api/workouts/${workoutId}`, {
            headers: { 'Authorization': `Bearer ${token}` }
        });

        const data = await response.json();

        changePage('constructor-page');

        const wName = document.querySelector('#constructor-page input[type="text"]');

        if (wName) {
            wName.value = data.name;
        }

        const tbody = document.querySelector('#constructor-page tbody');

        if (tbody) {
            tbody.innerHTML = '';
        }

        data.exercises.forEach(e => {
            const tr = document.createElement('tr');

            tr.dataset.exId = e.id_ex;

            tr.innerHTML = `
                <td>
                    ${e.name_ex}
                    <br>
                    <button class = "edit-button" onclick = "openExList(this.closest('tr'))">Редактировать</button>
                </td>
                <td>
                    <input type = "number" value = "${e.sets}" class = "auth-input">
                </td>
                <td>
                    <input type = "number" value="${e.reps}" class = "auth-input">
                </td>
                <td>
                    <button class = "edit-button" onclick = "this.closest('tr').remove()">X</button>
                </td>
            `;

            if (tbody) {
                tbody.appendChild(tr);
            }
        });
    }
    catch (ex) {
        console.error(ex);

        alert('Не удалось загрузить информацию о тренировке');
    }
}

async function exportWorkout(workoutId) {
    const token = localStorage.getItem('token');
    
    if (!token) {
        return;
    }

    try {
        const response = await fetch(`http://localhost:8080/api/workouts/${workoutId}`, {
            headers: { 'Authorization': `Bearer ${token}` }
        });

        if (!response.ok) {
            alert('Не удалось загрузить данные о тренировке');

            return;
        }

        const data = await response.json();

        const jsonString = JSON.stringify(data, null, 2);

        const blob = new Blob([jsonString], { type: "application/json" });

        const url = URL.createObjectURL(blob);

        const a = document.createElement('a');

        a.href = url;

        a.download = data.name + '.json';

        document.body.appendChild(a);

        a.click();
        
        document.body.removeChild(a);

        URL.revokeObjectURL(url);
    }
    catch (ex) {
        console.error(ex);

        alert('Не удалось выполнить экспорт тренировки');
    }
}

function importWorkout(currFile) {
    const file = currFile.files[0];

    if (!file) {
        return;
    }

    const reader = new FileReader();

    reader.onload = function(e) {
        try {
            const data = JSON.parse(e.target.result);

            if (!data.name || !data.exercises || !Array.isArray(data.exercises)) {
                alert('Ошибка! Неверный формат файла');

                return;
            }

            const tbody = document.querySelector('#constructor-page tbody');

            if (tbody) {
                tbody.innerHTML = '';
            }

            const nameOfW = document.querySelector('#constructor-page input[type = "text"]');
            
            if (nameOfW) {
                nameOfW.value = data.name;
            }

            data.exercises.forEach(ex => {
                const tr = document.createElement('tr');

                tr.dataset.exId = ex.id_ex;

                tr.innerHTML = `
                    <td>
                        ${ex.name_ex}
                        <br>
                        <button class = "edit-button" onclick = "openExList(this.closest('tr'))">Редактировать</button>
                    </td>
                    <td>
                        <input type = "number" value = "${ex.sets}" class = "auth-input">
                    </td>
                    <td>
                        <input type = "number" value = "${ex.reps}" class = "auth-input">
                    </td>
                    <td>
                        <button class = "edit-button" onclick = "this.closest('tr').remove()">X</button>
                    </td>
                `;
                
                if (tbody) {
                    tbody.appendChild(tr);
                }
            });

            alert('Успешный импорт тренировки!');
        }
        catch (ex) {
            console.error(ex);

            alert('Ошибка чтения файла');
        }

        currFile.value = '';
    }

    reader.readAsText(file);
}

const recordButton = document.querySelector('#records-page .set-record .section-button');

if (recordButton) {
    recordButton.onclick = setNewRecord;
}

const mainChangePage = changePage;

changePage = function(pageId) {
    mainChangePage(pageId);

    if (pageId == 'records-page') {
        loadRecords();
    }

    if (pageId == 'favorite-exercises-page') {
        loadFavoriteEx();
    }

    if (pageId == 'favorite-workouts-page') {
        loadFavoriteW();
    }
}