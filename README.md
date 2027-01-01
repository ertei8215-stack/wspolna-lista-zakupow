# 🛒 Wspólna lista zakupów

Prosta aplikacja webowa (PWA) na telefon: kilka osób dodaje, odhacza i usuwa produkty, a zmiany pojawiają się u wszystkich **na żywo**.

Bez opłat: strona na **GitHub Pages**, dane w **darmowym Supabase** (Postgres + Realtime).

## Jak to działa

- `index.html` — cała aplikacja w jednym pliku (HTML + CSS + JS, biblioteka Supabase z CDN)
- `supabase-setup.sql` — tabela i uprawnienia (wklejasz w SQL Editor w Supabase)
- Zmiany w bazie słucha każdy telefon przez Supabase Realtime (`postgres_changes`) — dodanie, odhaczenie i usunięcie produktu widać u wszystkich w momencie zmiany
- Kto co dodał: każda osoba wybiera siebie w prawym górnym rogu („Kto dodaje?”), można dopisać nowe osoby

## Konfiguracja (5 minut)

1. **Supabase** — załóż darmowe konto na https://supabase.com i projekt (wybierz region Frankfurt, darmowy plan).
2. W Supabase otwórz **SQL Editor** → **New query** → wklej całą zawartość `supabase-setup.sql` → **Run**.
3. W Supabase otwórz **Settings → API Keys** → skopiuj **Project URL** i **Publishable key** (albo stary `anon` key).
4. W `index.html` na górze wpisz je w dwóch miejscach:

   ```js
   const SUPABASE_URL = 'https://xxxxx.supabase.co';
   const SUPABASE_KEY = 'sb_publishable_...';
   ```
5. W Supabase otwórz **Database → Replication** i włącz Replication dla tabeli `items` (albo w SQL patrz ostatnia linia `supabase-setup.sql`).
6. Commit i push na GitHub. Wejdź w **Settings → Pages → Source: Deploy from a branch → main → / (root) → Save**. Po chwili strona będzie pod `https://<login>.github.io/wspolna-lista-zakupow/`.

## Uwagi o bezpieczeństwie

- `Publishable key` / `anon key` są **publiczne** — normalne, że są w `index.html`. Ochronę daje Row Level Security w `supabase-setup.sql` (tabela `items` jest dostępna dla każdego, kto zna link — dokładnie tak, jak wspólna lista zakupów).
- Jeśli chcesz ograniczyć dostęp do znajomych, dopisz własną weryfikację (np. link z kodem) albo Supabase Auth.
- Darmowy plan Supabase ma limity: 500 MB bazy, 2 mln wiadomości realtime/mies., 200 połączeń jednocześnie — dla kilku osób to z ogromnym zapasem.
- Darmowy projekt Supabase może się uśpić po ok. tygodniu bez ruchu — po pierwszym wejściu na stronę sam się wybudza (kilkanaście sekund).

## Funkcje

- dodawanie produktu z ilością, odhaczanie, usuwanie, „usuń kupione”
- licznik pozycji („do kupienia” / „kupione”)
- kto dodał + kiedy („5 min temu”)
- wybór osoby i dodawanie nowych osób
- stan połączenia (zielona/kropka żółta)
