-- Execute no SQL Editor do Supabase.
create table if not exists alunos (
  id text primary key, nome text not null, turma text not null, trilha text check (trilha in ('Coder','Designer')),
  telefone text, email text, nascimento date, idade int, cpf text, foto text
);
create table if not exists frequencia (
  id bigint generated always as identity primary key,
  aluno_id text not null, data date not null, status text not null check (status in ('presente','falta')),
  motivo text, hora text, unique (aluno_id, data)
);
create table if not exists visitantes (
  id bigint generated always as identity primary key,
  data date not null, nome text not null, documento text not null, motivo text, destino text, entrada text, saida text
);
create table if not exists ocorrencias (
  id bigint generated always as identity primary key,
  data date not null, hora text not null, descricao text not null, aluno_id text, usuario text
);
create table if not exists auditoria (
  id bigint generated always as identity primary key,
  usuario text not null, acao text not null, entidade text not null, detalhe text, criado_em timestamptz not null default now()
);

do $$ declare t text; begin
  foreach t in array array['alunos','frequencia','visitantes','ocorrencias','auditoria'] loop
    execute format('alter table %I enable row level security', t);
    execute format('drop policy if exists "auth_all" on %I', t);
    execute format('create policy "auth_all" on %I for all to authenticated using (true) with check (true)', t);
  end loop;
end $$;

-- Tempo real do painel
alter publication supabase_realtime add table frequencia, alunos;

-- Usuários: crie em Authentication > Users (e-mail + senha):
-- everson.menezes@ucb.br, leidiana.santos@ucb.br, luciano.loa@ucb.br, braga@p.ucb.br, vilson.hartmann@p.ucb.br
