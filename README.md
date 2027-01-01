# 🏠 Wspólna lista zakupów + 🧊 Lodówka

Aplikacja webowa (PWA) na telefon: kilka osób dodaje, odhacza i usuwa produkty, a zmiany pojawiają się u wszystkich **na żywo**.

Bez opłat: strona na **GitHub Pages**, dane w **darmowym Supabase** (Postgres + Realtime).

## Co jest w repozytorium

- `index.html` — cała aplikacja (HTML + CSS + JS, biblioteka Supabase z CDN)
- `supabase-setup.sql` — dwie tabele (`items`, `fridge`) i uprawnienia
- `README.md` — ten plik

## Krok po kroku — konfiguracja (5–10 minut)

Robisz to **raz**. Po tym każdy telefon otwiera ten sam link i widzi tę samą listę.

### Krok 1. Załóż darmowe konto Supabase i projekt

1. Wejdź na https://supabase.com → **Start your project** / **Sign up** (konto na e-mail lub GitHub).
2. Po zalogowaniu kliknij **New project**.
3. Wypełnij: nazwa projektu (dowolna), **Database Password** (zapisz je sobie — przyda się tylko w panelu), **Region: Frankfurt** (najbliżej Polski), plan **Free**.
4. Kliknij **Create new project** i poczekaj, aż projekt się utworzy (kilkanaście sekund do minuty).

### Krok 2. Wklej SQL i utwórz tabele

1. W panelu projektu po lewej otwórz **SQL Editor** (ikonka `>_`).
2. Kliknij **New query**.
3. Otwórz plik `supabase-setup.sql` z tego repozytorium na GitHubie, skopiuj **całą** jego zawartość, wklej do edytora.
4. Kliknij **Run** (lub Ctrl+Enter). Powinno pojawić się „Success”.
   - Jeśli przy linijkach `alter publication supabase_realtime add table ...` pojawi się błąd „already member of publication”, ten błąd można zignorować — tabela już jest dodana.
5. Dla pewności: **Database → Publications** i przy `supabase_realtime` sprawdź, że przełączniki przy `items` i `fridge` są włączone. Jeśli nie — włącz je.

### Krok 3. Skopiuj URL projektu i klucz

1. W panelu Supabase otwórz **Settings → API Keys**.
2. Skopiuj **Project URL** — wygląda jak `https://abcdefgh.supabase.co`.
3. Skopiuj **Publishable key** — zaczyna się od `sb_publishable_` (jeśli widzisz stary `anon` key, też zadziała).

Ten klucz jest **publiczny** — może być w kodzie strony. Ochronę daje Row Level Security, które ustawił SQL z kroku 2. **Nie** kopiuj `sb_secret_` / `service_role`.

### Krok 4. Wklej dane do `index.html`

1. Na GitHubie otwórz repozytorium → plik `index.html` → ikonka ołówka (**Edit this file**).
2. Na górze pliku (w siódmej linijce) znajdziesz:

   ```js
   const SUPABASE_URL = 'TWOJ_PLIK_URL';
   const SUPABASE_KEY = 'TWOJA_PUBLISHABLE_KEY';
   ```

3. Podmień na swoje wartości, np.:

   ```js
   const SUPABASE_URL = 'https://abcdefgh.supabase.co';
   const SUPABASE_KEY = 'sb_publishable_...';
   ```

4. Kliknij **Commit changes** → **Commit changes** (zostaw domyślny branch `main`).

> Po tej zmianie trzeba ją jeszcze przenieść na branch `gh-pages` (na nim stoi strona). Zrób to samo: otwórz `index.html`, kliknij ołówek, ale **zanim zmienisz cokolwiek** — w górze edytora zmień gałąź na `gh-pages`? Najprościej: w edytorze GitHub zmień branch na `gh-pages` i podmień tam te dwie linijki tak samo.

### Krok 5. Włącz stronę GitHub Pages

1. W repozytorium na GitHubie: **Settings → Pages**.
2. W **Build and deployment → Source** wybierz **Deploy from a branch**.
3. W **Branch** wybierz `gh-pages`, w folderze wybierz `/ (root)` → **Save**.
4. Odczekaj 1–2 minuty. Adres strony: `https://ertei8215-stack.github.io/wspolna-lista-zakupow/`.
5. Otwórz ten adres na telefonie. Powinno być widać zieloną kropkę (połączenie OK) i nie powinno być żółtego bannera.

### Krok 6. (opcjonalnie) Rozpoznawanie produktu ze zdjęcia

Bez tego kroku zdjęcie i tak działa — OCR odczyta datę ważności, a nazwę wpiszesz ręcznie.

1. Wejdź na https://aistudio.google.com/apikey, zaloguj się kontem Google, kliknij **Create API key** i skopiuj klucz.
2. W `index.html` (na branchu `gh-pages`) podmień:

   ```js
   const GEMINI_KEY = '';
   ```

   na:

   ```js
   const GEMINI_KEY = 'AIza...';
   ```

3. Commit changes.

Klucz Gemini jest widoczny w kodzie strony. Do użytku rodzinnego to zwykle OK; jeśli obawiasz się wykorzystania, użyj osobnego klucza tylko do tej aplikacji i pilnuj limitu w AI Studio.

## Jak używać

- **Kto dodaje?** — górny prawy róg, wybierz siebie albo dopisz nową osobę.
- **🛒 Zakupy** — wpisz produkt + ilość → **Dodaj**; kółko przy produkcie = kupione; × = usuń.
- **🧊 Lodówka** — wpisz produkt, ilość i (opcjonalnie) datę ważności → **Dodaj**. Produkty sortują się po dacie; czerwony/żółty/zielony znacznik = stan.
- **📷** — zrób zdjęcie opakowania. Aplikacja rozpozna produkt (jeśli jest klucz Gemini) i datę ważności, pokaże formularz do sprawdzenia/poprawy → **Dodaj do listy**.
- **Brak zasięgu / bazy** — u góry żółty banner, lista zapisuje się tylko lokalnie na tym telefonie.

## Problemy

| Objaw | Co zrobić |
|---|---|
| Żółty banner „Brak połączenia z bazą” | Sprawdź, czy w `index.html` na branchu `gh-pages` są wpisane prawdziwe `SUPABASE_URL` i `SUPABASE_KEY` (nie `TWOJ...`) i czy zrobiłeś commit. |
| Zmiany nie pojawiają się u drugiej osoby | Sprawdź **Database → Publications**: przy `supabase_realtime` muszą być włączone `items` i `fridge`. |
| `Error 401` w konsoli | Zły klucz — użyj `Publishable key` (sb_publishable_...) lub starego `anon`, nie `secret`. |
| Strona 404 | **Settings → Pages**: musi być branch `gh-pages`, folder `/ (root)`, zapisane. |
| Projekt Supabase „paused” | Darmowy projekt po ~7 dniach bez ruchu jest wstrzymywany — w panelu kliknij **Restore**; potem otwieraj stronę częściej. |
