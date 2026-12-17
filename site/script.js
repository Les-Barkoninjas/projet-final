// Adaptateur de stockage des messages : prêt à être connecté au stockage de B
const STORAGE_KEY = 'projet_final_messages';

const messageStorage = {
  load() {
    try {
      const raw = localStorage.getItem(STORAGE_KEY);
      return raw ? JSON.parse(raw) : [];
    } catch {
      return [];
    }
  },
  save(messages) {
    localStorage.setItem(STORAGE_KEY, JSON.stringify(messages));
  },
};

const form = document.querySelector('#message-form');
const input = document.querySelector('#message-input');
const list = document.querySelector('#messages-list');
const emptyState = document.querySelector('#empty-state');
const countBadge = document.querySelector('#message-count');
const feedback = document.querySelector('#form-feedback');
const charCount = document.querySelector('#char-count');

let messages = messageStorage.load();

function setFeedback(message, type) {
  feedback.textContent = message;
  feedback.classList.remove('is-success', 'is-error');
  if (type) {
    feedback.classList.add(type === 'error' ? 'is-error' : 'is-success');
  }
}

function updateCharCount() {
  const max = input.maxLength > 0 ? input.maxLength : 500;
  charCount.textContent = `${input.value.length} / ${max}`;
}

function formatDate(isoString) {
  return new Date(isoString).toLocaleString('fr-FR', {
    dateStyle: 'short',
    timeStyle: 'short',
  });
}

function renderMessages() {
  list.innerHTML = '';
  countBadge.textContent = String(messages.length);
  emptyState.hidden = messages.length > 0;

  messages.forEach((entry) => {
    const item = document.createElement('li');
    item.className = 'message-card';

    const text = document.createElement('p');
    text.className = 'message-text';
    text.textContent = entry.text;

    const meta = document.createElement('span');
    meta.className = 'message-meta';
    meta.textContent = `Anonyme · ${formatDate(entry.createdAt)}`;

    item.append(text, meta);
    list.append(item);
  });
}

form.addEventListener('submit', (event) => {
  event.preventDefault();

  const text = input.value.trim();
  if (!text) {
    setFeedback('Veuillez saisir un message avant de publier.', 'error');
    input.focus();
    return;
  }

  const entry = {
    id: crypto.randomUUID ? crypto.randomUUID() : String(Date.now()),
    text,
    createdAt: new Date().toISOString(),
  };

  messages = [entry, ...messages];
  messageStorage.save(messages);
  renderMessages();

  input.value = '';
  updateCharCount();
  setFeedback('Votre message a bien été publié et ajouté à la liste.', 'success');
});

input.addEventListener('input', () => {
  updateCharCount();
  if (feedback.classList.contains('is-error') && input.value.trim()) {
    setFeedback('', null);
  }
});

updateCharCount();
renderMessages();
