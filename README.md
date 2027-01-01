# 🏠 Wspólna lista zakupów + 🧊 Lodówka

Aplikacja webowa (PWA) na telefon: kilka osób dodaje, odhacza i usuwa produkty, a zmiany pojawiają się u wszystkich **na żywo**.

Bez opłat: strona na **GitHub Pages**, dane w **darmowym Supabase** (Postgres + Realtime).

## Dwie zakładki

- **🛒 Zakupy** — lista do kupienia z ilością, kto dodał i kiedy; odhaczanie, usuwanie, „usuń kupione”
- **🧊 Lodówka** — co ktoś włożył do lodówki (z ilością i opcjonalną datą ważności). Widać, kto co włożył i kiedy, a przeterminowane / kończące się rzeczy są oznaczone kolorami (czerwony = po dacie lub dziś, żółty = do jutra, zielony = data ważności). Kliknięcie × = zjedzone / usunięte.

## Jak to działa

- `index.html` — cała aplikacja w jednym pliku (HTML + CSS + JS, biblioteka Supabase z CDN)
- `supabase-setup.sql` — dwie tabele (`items`, `fridge`) i uprawnienia (wklejasz w SQL Editor w Supabase)
- Zmiany w bazie słucha każdy telefon przez Supabase Realtime (`postgres_changes`) — dodanie, odhaczenie i usunięcie widać u wszystkich od razu
- Kto co dodał: każda osoba wybiera siebie w prawym górnym rogu („Kto dodaje?”), można dopisać nowe osoby
- **Bez skonfigurowanej bazy** aplikacja działa dalej, ale zapisuje dane tylko na tym telefonie (wtedy u góry jest żółta informacja)

## Konfiguracja (5 minut)

1. **Supabase** — załóż darmowe konto na https://supabase.com i projekt (region Frankfurt, darmowy plan).
2. W Supabase otwórz **SQL Editor** → **New query** → wklej całą zawartość `supabase-setup.sql` → **Run**.
3. W Supabase otwórz **Settings → API Keys** → skopiuj **Project URL** i **Publishable key** (albo stary `anon` key).
4. W `index.html` na górze wpisz je w dwóch miejscach:

   ```js
   const SUPABASE_URL = 'https://xxxxx.supabase.co';
   const SUPABASE_KEY = 'sb_publishable_...';
   ```
5. W Supabase otwórz **Database → Replication** i włącz Replication dla tabel `items` i `fridge`.
6. Commit i push na GitHub. Wejdź w **Settings → Pages → Build and deployment → Source: Deploy from a branch → branch `gh-pages` → / (root) → Save**. Po chwili strona będzie pod `https://<login>.github.io/wspolna-lista-zakupow/`.

## Uwagi o bezpieczeństwie

- `Publishable key` / `anon key` są **publiczne** — normalne, że są w `index.html`. Ochronę daje Row Level Security w `supabase-setup.sql` (tabele dostępne dla każdego, kto zna link — jak wspólna lista zakupów).
- Jeśli chcesz ograniczyć dostęp do znajomych, dopisz własną weryfikację (np. link z kodem) albo Supabase Auth.
- Limity darmowego planu Supabase: 500 MB bazy, 2 mln wiadomości realtime/mies., 200 połączeń jednocześnie — dla kilku osób to ogromny zapas.
- Darmowy projekt Supabase może się uśpić po ok. tygodniu bez ruchu — po pierwszym wejściu na stronę sam się wybudza (kilkanaście sekund).
