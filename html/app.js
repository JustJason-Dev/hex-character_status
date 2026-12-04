const editor = document.getElementById('editor');
const viewer = document.getElementById('viewer');
const input = document.getElementById('statusInput');
const count = document.getElementById('count');

function post(name, data = {}) {
    fetch(`https://${GetParentResourceName()}/${name}`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json; charset=UTF-8' },
        body: JSON.stringify(data)
    });
}

window.addEventListener('message', (event) => {
    const data = event.data || {};
    if (data.action === 'openEditor') {
        viewer.classList.add('hidden');
        editor.classList.remove('hidden');
        input.focus();
    } else if (data.action === 'closeEditor') {
        editor.classList.add('hidden');
    } else if (data.action === 'showStatus') {
        editor.classList.add('hidden');
        document.getElementById('playerName').textContent = data.name || 'Character';
        document.getElementById('playerStatus').textContent = data.status || '';
        viewer.classList.remove('hidden');
        clearTimeout(window.viewerTimeout);
        window.viewerTimeout = setTimeout(() => {
            viewer.classList.add('hidden');
            clearTimeout(window.viewerTimeout);
            post('dismissStatus'); // Return keyboard and mouse focus to the game.
        }, 9000);
    }
});

input.addEventListener('input', () => count.textContent = `${input.value.length} / 180`);
document.getElementById('save').addEventListener('click', () => {
    post('saveStatus', { status: input.value });
    input.value = '';
    count.textContent = '0 / 180';
});
document.getElementById('cancel').addEventListener('click', () => post('close'));
document.addEventListener('keydown', (event) => {
    if (event.key === 'Escape') {
        if (!editor.classList.contains('hidden')) {
            post('close');
        } else if (!viewer.classList.contains('hidden')) {
            viewer.classList.add('hidden');
            post('dismissStatus');
        }
    }

    // Backspace closes the read-status panel, but remains usable for text editing.
    if (event.key === 'Backspace' && !viewer.classList.contains('hidden')) {
        event.preventDefault();
        viewer.classList.add('hidden');
        clearTimeout(window.viewerTimeout);
        post('dismissStatus');
    }
});
