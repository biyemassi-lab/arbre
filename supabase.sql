-- À exécuter dans Supabase : SQL Editor > New query > Run
-- Mode "publication immédiate" : les feuilles apparaissent en direct, la modération se fait après coup.

create table public.leaves (
  id          uuid primary key default gen_random_uuid(),
  name        text check (char_length(name) <= 40),
  message     text not null check (char_length(message) between 3 and 280),
  approved    boolean not null default true,    -- true = visible tout de suite
  created_at  timestamptz not null default now()
);

alter table public.leaves enable row level security;

-- Le public peut LIRE les feuilles visibles
create policy "lecture publique"
  on public.leaves for select
  to anon
  using (approved = true);

-- Le public peut DÉPOSER une feuille (jamais modifier ni supprimer)
create policy "dépôt public"
  on public.leaves for insert
  to anon
  with check (approved = true);

-- Active le temps réel sur la table
alter publication supabase_realtime add table public.leaves;

-- MODÉRATION : Supabase > Table Editor > leaves
--   * supprimer la ligne : la feuille disparaît de l'arbre de tous les visiteurs, en direct
--
-- OPTION modération préalable (rien n'est visible avant validation) :
--   remplacer "default true" par "default false" et "with check (approved = true)" par "with check (approved = false)".
--   Les feuilles apparaissent alors en direct dès que vous cochez "approved".
--   (Dans ce mode, l'auteur ne voit pas sa feuille tout de suite : adapter le message de confirmation.)
