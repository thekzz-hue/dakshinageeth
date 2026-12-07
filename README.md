# അഗം — ദക്ഷിണഗീതിക | Digital magazine website

This is the continuous-scrolling PDF magazine reader. Keep `index.html` and `updated.pdf` in this same folder.

## IMPORTANT: Start the website correctly on Windows

Do **not** double-click `index.html`. Chrome blocks PDF.js from loading a local PDF through a `file:///` address.

1. Keep `updated.pdf` in this folder, beside `index.html`.
2. Double-click **`start-magazine.bat`**. A black command window will open and start a local web server.
3. In Chrome, open **http://localhost:8000** (the batch file may open it automatically).
4. Keep the black command window open while using the magazine. Close it when finished.

If Windows says `py` is not recognised, install Python 3 from https://www.python.org/downloads/ and select **Add Python to PATH** during installation. Then run `start-magazine.bat` again. Alternatively, open PowerShell in this folder and run:

```powershell
python -m http.server 8000
```

Then visit http://localhost:8000.

## Folder layout

```text
digital-magazine/
├── index.html
├── updated.pdf
├── start-magazine.bat
└── audio/
    ├── page-01.mp3
    ├── page-02.mp3
    └── ...
```

The PDF's page 1 is used as the animated cover. The reader begins at PDF page 2. The contents links can be edited in the `contents` array in `index.html`.

## Audio files

Add one MP3 per PDF page in `audio/`, named `page-01.mp3`, `page-02.mp3`, ... `page-54.mp3`.

## Internet connection

The first load requires internet access because PDF.js and Malayalam fonts are loaded from CDNs.
