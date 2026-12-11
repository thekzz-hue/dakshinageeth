# അഗം — ദക്ഷിണഗീതിക | Digital magazine website

Continuous-scrolling PDF magazine reader with story-wise audio and screen-aware page fitting.

## Run on Windows
1. Keep `updated.pdf` beside `index.html`.
2. Double-click `start-magazine.bat`.
3. Open `http://localhost:8000` in Chrome if it does not open automatically.
4. Keep the command window open while reading.

Do not double-click `index.html`; use the local server so PDF.js can load the PDF.

## Story-wise audio setup
Open `index.html` in a text editor and find `const STORIES = [...]`. Each story has:
- `id`: unique story identifier
- `title`: story title shown in the audio player
- `page`: first PDF page of that story
- `audioFile`: MP3 filename inside the `audio` folder, or `null` to hide the audio button

Example:
```js
{id:'story-01', title:'മരം… അതൊരു അദ്ഭുതമാണ്', page:7, audioFile:'story-01.mp3'}
{id:'story-02', title:'സ്മരണാഞ്ജലി', page:9, audioFile:null}
```
Put the corresponding MP3 in `audio/story-01.mp3`. The audio button appears only on the story's starting page. A single recording can cover the entire story across multiple PDF pages. Stories with `audioFile:null` show no audio button.

The `STORIES` list currently uses provisional article titles/page starts from the earlier PDF review. Update titles and start pages against the final draft.

## Page fitting
PDF pages preserve their original aspect ratio and scale to the available screen width and height. Desktop and mobile layouts are adjusted independently; landscape and portrait pages are both supported.

## Folder layout
```text
digital-magazine/
├── index.html
├── updated.pdf
├── start-magazine.bat
└── audio/
    ├── story-01.mp3
    ├── story-02.mp3
    └── ...
```

PDF.js and Malayalam fonts load from CDNs, so internet access is required.
