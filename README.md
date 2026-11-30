# Jest a Sec — Random Joke Generator

A cheerful, responsive random joke generator using the [Official Joke API](https://official-joke-api.appspot.com/). Click **Get me a joke** to fetch a fresh two-part joke. You can also copy or share the current joke.

## Run locally

Open `index.html` in a browser, or serve the project with a static server:

```bash
python3 -m http.server 8000
```

Then visit `http://localhost:8000`.

## API

The app requests `https://official-joke-api.appspot.com/random_joke` directly from the browser. No API key or backend is required. An internet connection is needed to fetch new jokes. A sample joke is shown on page load so the app is not blank before the first request.
