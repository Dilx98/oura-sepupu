-- OURA: skrip setup database (tampal SEMUA dalam Supabase > SQL Editor > Run). Selamat dijalankan sekali sahaja.

create extension if not exists pgcrypto;

create table if not exists public.rumah_acara (
  "id" uuid default gen_random_uuid() not null,
  "tarikh" date not null,
  "masa" text,
  "tajuk" text not null,
  "siapa" text default 'Berdua'::text,
  "oleh" text,
  "created_at" timestamp with time zone default now(),
  "kategori" text default 'Lain-lain'::text
);

create table if not exists public.rumah_ahli (
  "user_id" uuid not null,
  "nama" text not null,
  "created_at" timestamp with time zone default now(),
  "avatar" text,
  "tema" text default 'gelap'::text,
  "bahasa" text default 'ms'::text,
  "jejak_kitaran" boolean default false,
  "kongsi_kitaran" boolean default true,
  "kitaran_panjang" integer default 28,
  "haid_panjang" integer default 5
);

create table if not exists public.rumah_bayaran (
  "id" uuid default gen_random_uuid() not null,
  "hutang_id" uuid not null,
  "jumlah" numeric not null,
  "tarikh" date not null,
  "oleh" text,
  "created_at" timestamp with time zone default now()
);

create table if not exists public.rumah_belanja (
  "id" uuid default gen_random_uuid() not null,
  "jumlah" numeric not null,
  "tarikh" date not null,
  "kategori" text not null,
  "kad" text,
  "nota" text,
  "oleh" text,
  "user_id" uuid default auth.uid(),
  "created_at" timestamp with time zone default now(),
  "resit" text
);

create table if not exists public.rumah_chores (
  "id" uuid default gen_random_uuid() not null,
  "tajuk" text not null,
  "siapa" text default 'Berdua'::text,
  "kekerapan" text default 'mingguan'::text not null,
  "hari" integer,
  "last_done" date,
  "done_oleh" text,
  "oleh" text,
  "created_at" timestamp with time zone default now()
);

create table if not exists public.rumah_config (
  "id" integer default 1 not null,
  "gaji" numeric default 3000,
  "had" numeric default 2400,
  "had_makan" numeric default 600,
  "bayar_hutang" numeric default 600,
  "hari_gaji" integer default 21 not null
);

create table if not exists public.rumah_hutang (
  "id" uuid default gen_random_uuid() not null,
  "nama" text not null,
  "baki_asal" numeric default 0 not null,
  "created_at" timestamp with time zone default now()
);

create table if not exists public.rumah_jemputan (
  "email" text not null,
  "nama" text not null,
  "created_at" timestamp with time zone default now()
);

create table if not exists public.rumah_kereta (
  "id" integer default 1 not null,
  "tarikh_mula" date,
  "km" integer,
  "updated_at" timestamp with time zone default now()
);

create table if not exists public.rumah_kitaran (
  "id" uuid default gen_random_uuid() not null,
  "user_id" uuid default auth.uid() not null,
  "mula" date not null,
  "tamat" date,
  "created_at" timestamp with time zone default now()
);

create table if not exists public.rumah_kitaran_log (
  "id" uuid default gen_random_uuid() not null,
  "user_id" uuid default auth.uid() not null,
  "tarikh" date not null,
  "berat" numeric,
  "suhu" numeric,
  "air" integer,
  "tidur" numeric,
  "simptom" text[] default '{}'::text[],
  "mood" text[] default '{}'::text[],
  "tenaga" text,
  "ujian_ov" text,
  "kulit" text[] default '{}'::text[],
  "intim" text,
  "nota" text,
  "updated_at" timestamp with time zone default now()
);

create table if not exists public.rumah_langganan (
  "id" uuid default gen_random_uuid() not null,
  "nama" text not null,
  "domain" text,
  "harga" numeric not null,
  "kitaran" text default 'bulanan'::text not null,
  "hari_bayar" integer,
  "bulan_bayar" integer,
  "kad" text,
  "oleh" text,
  "created_at" timestamp with time zone default now()
);

create table if not exists public.rumah_selesai (
  "id" uuid default gen_random_uuid() not null,
  "tarikh" date not null,
  "oleh" text,
  "jenis" text,
  "ref" text,
  "created_at" timestamp with time zone default now()
);

create table if not exists public.rumah_servis (
  "no" integer not null,
  "tarikh" date,
  "km" integer,
  "oleh" text,
  "created_at" timestamp with time zone default now()
);

create table if not exists public.rumah_simpan (
  "id" uuid default gen_random_uuid() not null,
  "tabung_id" uuid not null,
  "jumlah" numeric not null,
  "tarikh" date not null,
  "oleh" text,
  "created_at" timestamp with time zone default now()
);

create table if not exists public.rumah_tabung (
  "id" uuid default gen_random_uuid() not null,
  "nama" text not null,
  "sasaran" numeric not null,
  "tarikh" date,
  "created_at" timestamp with time zone default now()
);

create table if not exists public.rumah_tugas (
  "id" uuid default gen_random_uuid() not null,
  "tarikh" date not null,
  "masa" text,
  "tajuk" text not null,
  "siapa" text default 'Berdua'::text,
  "siap" boolean default false,
  "oleh" text,
  "created_at" timestamp with time zone default now()
);

do $$ begin alter table public.rumah_acara add constraint rumah_acara_c0 PRIMARY KEY (id); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_ahli add constraint rumah_ahli_c1 CHECK (((haid_panjang >= 1) AND (haid_panjang <= 15))); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_ahli add constraint rumah_ahli_c2 CHECK (((kitaran_panjang >= 15) AND (kitaran_panjang <= 60))); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_ahli add constraint rumah_ahli_c3 PRIMARY KEY (user_id); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_bayaran add constraint rumah_bayaran_c6 CHECK ((jumlah > (0)::numeric)); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_bayaran add constraint rumah_bayaran_c7 PRIMARY KEY (id); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_belanja add constraint rumah_belanja_c8 CHECK ((jumlah > (0)::numeric)); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_belanja add constraint rumah_belanja_c9 PRIMARY KEY (id); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_chores add constraint rumah_chores_c10 CHECK (((hari >= 0) AND (hari <= 31))); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_chores add constraint rumah_chores_c11 CHECK ((kekerapan = ANY (ARRAY['harian'::text, 'mingguan'::text, 'bulanan'::text]))); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_chores add constraint rumah_chores_c12 PRIMARY KEY (id); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_config add constraint rumah_config_c13 CHECK (((hari_gaji >= 1) AND (hari_gaji <= 28))); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_config add constraint rumah_config_c14 CHECK ((id = 1)); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_config add constraint rumah_config_c15 PRIMARY KEY (id); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_hutang add constraint rumah_hutang_c16 PRIMARY KEY (id); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_jemputan add constraint rumah_jemputan_c17 PRIMARY KEY (email); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_kereta add constraint rumah_kereta_c18 CHECK ((id = 1)); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_kereta add constraint rumah_kereta_c19 PRIMARY KEY (id); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_kitaran add constraint rumah_kitaran_c20 CHECK (((tamat IS NULL) OR (tamat >= mula))); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_kitaran add constraint rumah_kitaran_c21 PRIMARY KEY (id); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_kitaran_log add constraint rumah_kitaran_log_c23 PRIMARY KEY (id); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_kitaran_log add constraint rumah_kitaran_log_c25 UNIQUE (user_id, tarikh); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_langganan add constraint rumah_langganan_c26 CHECK (((bulan_bayar >= 1) AND (bulan_bayar <= 12))); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_langganan add constraint rumah_langganan_c27 CHECK ((harga >= (0)::numeric)); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_langganan add constraint rumah_langganan_c28 CHECK (((hari_bayar >= 1) AND (hari_bayar <= 31))); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_langganan add constraint rumah_langganan_c29 CHECK ((kitaran = ANY (ARRAY['bulanan'::text, 'tahunan'::text]))); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_langganan add constraint rumah_langganan_c30 PRIMARY KEY (id); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_selesai add constraint rumah_selesai_c31 PRIMARY KEY (id); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_servis add constraint rumah_servis_c32 CHECK (((no >= 1) AND (no <= 9))); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_servis add constraint rumah_servis_c33 PRIMARY KEY (no); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_simpan add constraint rumah_simpan_c34 CHECK ((jumlah <> (0)::numeric)); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_simpan add constraint rumah_simpan_c35 PRIMARY KEY (id); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_tabung add constraint rumah_tabung_c37 PRIMARY KEY (id); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_tabung add constraint rumah_tabung_c38 CHECK ((sasaran > (0)::numeric)); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_tugas add constraint rumah_tugas_c39 PRIMARY KEY (id); exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_ahli add constraint rumah_ahli_c4 FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE; exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_bayaran add constraint rumah_bayaran_c5 FOREIGN KEY (hutang_id) REFERENCES rumah_hutang(id) ON DELETE CASCADE; exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_kitaran add constraint rumah_kitaran_c22 FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE; exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_kitaran_log add constraint rumah_kitaran_log_c24 FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE; exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter table public.rumah_simpan add constraint rumah_simpan_c36 FOREIGN KEY (tabung_id) REFERENCES rumah_tabung(id) ON DELETE CASCADE; exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

CREATE OR REPLACE FUNCTION public.rumah_is_ahli()
 RETURNS boolean
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO ''
AS $function$
  select exists(select 1 from public.rumah_ahli where user_id=(select auth.uid()));
$function$;

CREATE OR REPLACE FUNCTION public.rumah_sertai()
 RETURNS text
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare e text := lower((select auth.jwt()->>'email')); j record;
begin
  if (select auth.uid()) is null then return 'tiada_login'; end if;
  if exists(select 1 from public.rumah_ahli where user_id=(select auth.uid())) then return 'ahli'; end if;
  -- Pengguna pertama yang daftar terus jadi pemilik app
  if not exists(select 1 from public.rumah_ahli) then
    insert into public.rumah_ahli(user_id,nama,jejak_kitaran) values((select auth.uid()), coalesce(nullif(split_part(e,'@',1),''),'Saya'), true);
    return 'ahli';
  end if;
  select * into j from public.rumah_jemputan where lower(email)=e;
  if not found then return 'tiada_jemputan'; end if;
  insert into public.rumah_ahli(user_id,nama) values((select auth.uid()), j.nama);
  delete from public.rumah_jemputan where lower(email)=e;
  return 'ahli';
end $function$;

revoke execute on function public.rumah_is_ahli(), public.rumah_sertai() from anon, public;
grant execute on function public.rumah_is_ahli(), public.rumah_sertai() to authenticated;

alter table public.rumah_acara enable row level security;

alter table public.rumah_ahli enable row level security;

alter table public.rumah_bayaran enable row level security;

alter table public.rumah_belanja enable row level security;

alter table public.rumah_chores enable row level security;

alter table public.rumah_config enable row level security;

alter table public.rumah_hutang enable row level security;

alter table public.rumah_jemputan enable row level security;

alter table public.rumah_kereta enable row level security;

alter table public.rumah_kitaran enable row level security;

alter table public.rumah_kitaran_log enable row level security;

alter table public.rumah_langganan enable row level security;

alter table public.rumah_selesai enable row level security;

alter table public.rumah_servis enable row level security;

alter table public.rumah_simpan enable row level security;

alter table public.rumah_tabung enable row level security;

alter table public.rumah_tugas enable row level security;

drop policy if exists "ahli kemas kini diri" on public.rumah_ahli;
create policy "ahli kemas kini diri" on public.rumah_ahli for UPDATE to authenticated using ((user_id = ( SELECT auth.uid() AS uid))) with check ((user_id = ( SELECT auth.uid() AS uid)));

drop policy if exists "ahli lihat ahli" on public.rumah_ahli;
create policy "ahli lihat ahli" on public.rumah_ahli for SELECT to authenticated using (( SELECT rumah_is_ahli() AS rumah_is_ahli));

drop policy if exists "ahli sahaja" on public.rumah_jemputan;
create policy "ahli sahaja" on public.rumah_jemputan for ALL to authenticated using (( SELECT rumah_is_ahli() AS rumah_is_ahli)) with check (( SELECT rumah_is_ahli() AS rumah_is_ahli));

drop policy if exists "ahli sahaja" on public.rumah_config;
create policy "ahli sahaja" on public.rumah_config for ALL to authenticated using (( SELECT rumah_is_ahli() AS rumah_is_ahli)) with check (( SELECT rumah_is_ahli() AS rumah_is_ahli));

drop policy if exists "ahli sahaja" on public.rumah_belanja;
create policy "ahli sahaja" on public.rumah_belanja for ALL to authenticated using (( SELECT rumah_is_ahli() AS rumah_is_ahli)) with check (( SELECT rumah_is_ahli() AS rumah_is_ahli));

drop policy if exists "ahli sahaja" on public.rumah_hutang;
create policy "ahli sahaja" on public.rumah_hutang for ALL to authenticated using (( SELECT rumah_is_ahli() AS rumah_is_ahli)) with check (( SELECT rumah_is_ahli() AS rumah_is_ahli));

drop policy if exists "ahli sahaja" on public.rumah_bayaran;
create policy "ahli sahaja" on public.rumah_bayaran for ALL to authenticated using (( SELECT rumah_is_ahli() AS rumah_is_ahli)) with check (( SELECT rumah_is_ahli() AS rumah_is_ahli));

drop policy if exists "ahli sahaja" on public.rumah_acara;
create policy "ahli sahaja" on public.rumah_acara for ALL to authenticated using (( SELECT rumah_is_ahli() AS rumah_is_ahli)) with check (( SELECT rumah_is_ahli() AS rumah_is_ahli));

drop policy if exists "ahli sahaja" on public.rumah_tugas;
create policy "ahli sahaja" on public.rumah_tugas for ALL to authenticated using (( SELECT rumah_is_ahli() AS rumah_is_ahli)) with check (( SELECT rumah_is_ahli() AS rumah_is_ahli));

drop policy if exists "ahli sahaja" on public.rumah_chores;
create policy "ahli sahaja" on public.rumah_chores for ALL to authenticated using (( SELECT rumah_is_ahli() AS rumah_is_ahli)) with check (( SELECT rumah_is_ahli() AS rumah_is_ahli));

drop policy if exists "ahli sahaja" on public.rumah_tabung;
create policy "ahli sahaja" on public.rumah_tabung for ALL to authenticated using (( SELECT rumah_is_ahli() AS rumah_is_ahli)) with check (( SELECT rumah_is_ahli() AS rumah_is_ahli));

drop policy if exists "ahli sahaja" on public.rumah_selesai;
create policy "ahli sahaja" on public.rumah_selesai for ALL to authenticated using (( SELECT rumah_is_ahli() AS rumah_is_ahli)) with check (( SELECT rumah_is_ahli() AS rumah_is_ahli));

drop policy if exists "ahli sahaja" on public.rumah_servis;
create policy "ahli sahaja" on public.rumah_servis for ALL to authenticated using (( SELECT rumah_is_ahli() AS rumah_is_ahli)) with check (( SELECT rumah_is_ahli() AS rumah_is_ahli));

drop policy if exists "ahli sahaja" on public.rumah_simpan;
create policy "ahli sahaja" on public.rumah_simpan for ALL to authenticated using (( SELECT rumah_is_ahli() AS rumah_is_ahli)) with check (( SELECT rumah_is_ahli() AS rumah_is_ahli));

drop policy if exists "ahli sahaja" on public.rumah_kereta;
create policy "ahli sahaja" on public.rumah_kereta for ALL to authenticated using (( SELECT rumah_is_ahli() AS rumah_is_ahli)) with check (( SELECT rumah_is_ahli() AS rumah_is_ahli));

drop policy if exists "ahli sahaja" on public.rumah_langganan;
create policy "ahli sahaja" on public.rumah_langganan for ALL to authenticated using (( SELECT rumah_is_ahli() AS rumah_is_ahli)) with check (( SELECT rumah_is_ahli() AS rumah_is_ahli));

drop policy if exists "lihat: pemilik atau dikongsi" on public.rumah_kitaran;
create policy "lihat: pemilik atau dikongsi" on public.rumah_kitaran for SELECT to authenticated using ((( SELECT rumah_is_ahli() AS rumah_is_ahli) AND ((user_id = ( SELECT auth.uid() AS uid)) OR (EXISTS ( SELECT 1
   FROM rumah_ahli a
  WHERE ((a.user_id = rumah_kitaran.user_id) AND a.kongsi_kitaran))))));

drop policy if exists "padam: pemilik sahaja" on public.rumah_kitaran;
create policy "padam: pemilik sahaja" on public.rumah_kitaran for DELETE to authenticated using ((user_id = ( SELECT auth.uid() AS uid)));

drop policy if exists "tambah: pemilik sahaja" on public.rumah_kitaran;
create policy "tambah: pemilik sahaja" on public.rumah_kitaran for INSERT to authenticated with check ((( SELECT rumah_is_ahli() AS rumah_is_ahli) AND (user_id = ( SELECT auth.uid() AS uid))));

drop policy if exists "ubah: pemilik sahaja" on public.rumah_kitaran;
create policy "ubah: pemilik sahaja" on public.rumah_kitaran for UPDATE to authenticated using ((user_id = ( SELECT auth.uid() AS uid))) with check ((user_id = ( SELECT auth.uid() AS uid)));

drop policy if exists "lihat: pemilik atau dikongsi" on public.rumah_kitaran_log;
create policy "lihat: pemilik atau dikongsi" on public.rumah_kitaran_log for SELECT to authenticated using ((( SELECT rumah_is_ahli() AS rumah_is_ahli) AND ((user_id = ( SELECT auth.uid() AS uid)) OR (EXISTS ( SELECT 1
   FROM rumah_ahli a
  WHERE ((a.user_id = rumah_kitaran_log.user_id) AND a.kongsi_kitaran))))));

drop policy if exists "padam: pemilik sahaja" on public.rumah_kitaran_log;
create policy "padam: pemilik sahaja" on public.rumah_kitaran_log for DELETE to authenticated using ((user_id = ( SELECT auth.uid() AS uid)));

drop policy if exists "tambah: pemilik sahaja" on public.rumah_kitaran_log;
create policy "tambah: pemilik sahaja" on public.rumah_kitaran_log for INSERT to authenticated with check ((( SELECT rumah_is_ahli() AS rumah_is_ahli) AND (user_id = ( SELECT auth.uid() AS uid))));

drop policy if exists "ubah: pemilik sahaja" on public.rumah_kitaran_log;
create policy "ubah: pemilik sahaja" on public.rumah_kitaran_log for UPDATE to authenticated using ((user_id = ( SELECT auth.uid() AS uid))) with check ((user_id = ( SELECT auth.uid() AS uid)));

insert into storage.buckets(id,name,public) values('rumah-resit','rumah-resit',false) on conflict (id) do nothing;

drop policy if exists "rumah resit baca" on storage.objects;
create policy "rumah resit baca" on storage.objects for SELECT to authenticated using (((bucket_id = 'rumah-resit'::text) AND ( SELECT rumah_is_ahli() AS rumah_is_ahli)));

drop policy if exists "rumah resit tulis" on storage.objects;
create policy "rumah resit tulis" on storage.objects for INSERT to authenticated with check (((bucket_id = 'rumah-resit'::text) AND ( SELECT rumah_is_ahli() AS rumah_is_ahli)));

drop policy if exists "rumah resit padam" on storage.objects;
create policy "rumah resit padam" on storage.objects for DELETE to authenticated using (((bucket_id = 'rumah-resit'::text) AND ( SELECT rumah_is_ahli() AS rumah_is_ahli)));

drop policy if exists "rumah resit kemas kini" on storage.objects;
create policy "rumah resit kemas kini" on storage.objects for UPDATE to authenticated using (((bucket_id = 'rumah-resit'::text) AND ( SELECT rumah_is_ahli() AS rumah_is_ahli))) with check (((bucket_id = 'rumah-resit'::text) AND ( SELECT rumah_is_ahli() AS rumah_is_ahli)));

do $$ begin alter publication supabase_realtime add table public.rumah_ahli; exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter publication supabase_realtime add table public.rumah_jemputan; exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter publication supabase_realtime add table public.rumah_config; exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter publication supabase_realtime add table public.rumah_belanja; exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter publication supabase_realtime add table public.rumah_hutang; exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter publication supabase_realtime add table public.rumah_bayaran; exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter publication supabase_realtime add table public.rumah_acara; exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter publication supabase_realtime add table public.rumah_tugas; exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter publication supabase_realtime add table public.rumah_chores; exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter publication supabase_realtime add table public.rumah_tabung; exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter publication supabase_realtime add table public.rumah_simpan; exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter publication supabase_realtime add table public.rumah_kereta; exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter publication supabase_realtime add table public.rumah_servis; exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter publication supabase_realtime add table public.rumah_selesai; exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter publication supabase_realtime add table public.rumah_langganan; exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter publication supabase_realtime add table public.rumah_kitaran; exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

do $$ begin alter publication supabase_realtime add table public.rumah_kitaran_log; exception when duplicate_object or duplicate_table or invalid_table_definition then null; end $$;

insert into public.rumah_config(id) values(1) on conflict do nothing;

select 'OURA siap! Sekarang buka app dan daftar akaun.' as status;
