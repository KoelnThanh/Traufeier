-- =====================================================================
--  Küche ohne Anmeldung lesbar (Entscheidung Thanh, 01.12.2026)
--
--  planung.html zeigt die Küchenangaben jetzt auch ohne Login.
--  Dafür darf der öffentliche Schlüssel `kueche` lesen.
--
--  Bewusst in Kauf genommen: Wer Seite oder Repo kennt, kann die
--  Allergieangaben mit dem Schlüssel aus feier.js abrufen – genau wie
--  Steckbriefe und Gästeliste. Schreiben bleibt wie bisher nur Einfügen;
--  ändern und löschen kann anon weiterhin nicht.
--
--  Einmal im Supabase SQL-Editor ausführen. Rückgängig: ganz unten.
-- =====================================================================

drop policy if exists kueche_lesen on kueche;
create policy kueche_lesen on kueche
  for select to anon using (true);

grant select on kueche to anon;

-- Rückgängig machen (wieder nur für angemeldete Planer):
--   drop policy if exists kueche_lesen on kueche;
--   revoke select on kueche from anon;
