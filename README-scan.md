## 📷 Zdjęcie → produkt i data ważności

W paskach dodawania jest przycisk z aparatem (📷). Zdjęcie jest pomniejszane (max 1600 px, JPEG 0,85), a potem:

- jeśli ustawisz `GEMINI_KEY` — model Gemini rozpoznaje nazwę, ilość i próbuje odczytać datę ważności,
- Tesseract.js (OCR w przeglądarce, bez klucza) czyta tekst z opakowania i wyciąga datę w formatach `RRRR-MM-DD` lub `DD.MM.RRRR`,
- zawsze otwiera się formularz z rozpoznanymi wartościami — można je poprawić albo wpisać ręcznie i kliknąć „Dodaj do listy”.

Bez klucza Gemini działa tylko OCR daty (nazwę wpisujesz ręcznie). Klucz (darmowy plan): https://aistudio.google.com/apikey — wklej w `index.html` w `const GEMINI_KEY = 'AIza...';`.
