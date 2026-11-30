const API_URL = 'https://official-joke-api.appspot.com/random_joke';
const setupEl = document.getElementById('setup');
const punchlineEl = document.getElementById('punchline');
const contentEl = document.getElementById('jokeContent');
const button = document.getElementById('newJokeBtn');
const buttonText = document.getElementById('buttonText');
const jokeNumber = document.getElementById('jokeNumber');
const toastEl = document.getElementById('toast');
let jokeCount = 1;
let toastTimer;

function showToast(message) {
  toastEl.textContent = message;
  toastEl.classList.add('show');
  clearTimeout(toastTimer);
  toastTimer = setTimeout(() => toastEl.classList.remove('show'), 2200);
}

async function getJoke() {
  button.disabled = true;
  buttonText.textContent = 'Finding a good one…';
  contentEl.classList.add('loading');
  try {
    const response = await fetch(API_URL, { headers: { Accept: 'application/json' } });
    if (!response.ok) throw new Error(`Joke service returned ${response.status}`);
    const joke = await response.json();
    if (!joke.setup || !joke.punchline) throw new Error('The joke response was incomplete.');
    setupEl.textContent = joke.setup;
    punchlineEl.textContent = joke.punchline;
    jokeCount += 1;
    jokeNumber.textContent = `#${String(jokeCount).padStart(3, '0')}`;
    document.getElementById('hint').textContent = 'Go on, send it to someone who needs a smile.';
  } catch (error) {
    document.getElementById('hint').textContent = 'Could not reach the joke service. Check your connection and try again.';
    showToast('Oops! The jokes are taking a break. Try again in a moment.');
    console.error('Unable to fetch a joke:', error);
  } finally {
    button.disabled = false;
    buttonText.textContent = 'Get me a joke';
    contentEl.classList.remove('loading');
  }
}

function currentJoke() {
  return `${setupEl.textContent}\n${punchlineEl.textContent}`;
}

async function copyJoke() {
  try {
    await navigator.clipboard.writeText(currentJoke());
    showToast('Joke copied to clipboard!');
  } catch {
    showToast('Clipboard access is unavailable in this browser.');
  }
}

async function shareJoke() {
  const text = currentJoke();
  if (navigator.share) {
    try {
      await navigator.share({ title: 'A joke for you — Jest a Sec', text });
    } catch (error) {
      if (error.name !== 'AbortError') showToast('Could not share this joke.');
    }
  } else {
    try {
      await navigator.clipboard.writeText(text);
      showToast('Joke copied — share it with a friend!');
    } catch {
      showToast('Sharing is not available in this browser.');
    }
  }
}

button.addEventListener('click', getJoke);
document.getElementById('copyBtn').addEventListener('click', copyJoke);
document.getElementById('shareBtn').addEventListener('click', shareJoke);
