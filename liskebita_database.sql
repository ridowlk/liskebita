-- WARNING: This schema is for context only and is not meant to be run.
-- Table order and constraints may not be valid for execution.

CREATE TABLE public.admin (
  id bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  created_at timestamp with time zone NOT NULL DEFAULT now(),
  username text,
  password character varying,
  email text,
  nama text DEFAULT 'Administrator Piket'::text,
  CONSTRAINT admin_pkey PRIMARY KEY (id)
);
CREATE TABLE public.siswa (
  id bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  created_at timestamp with time zone NOT NULL DEFAULT now(),
  nis character varying,
  nama_siswa character varying,
  password text DEFAULT 'xirpl12026'::text,
  email text,
  CONSTRAINT siswa_pkey PRIMARY KEY (id)
);
CREATE TABLE public.guru (
  id bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  created_at timestamp with time zone NOT NULL DEFAULT now(),
  nip character varying,
  nama_guru character varying,
  jabatan text,
  password text DEFAULT 'xirpl12026'::text,
  email text,
  CONSTRAINT guru_pkey PRIMARY KEY (id)
);
CREATE TABLE public.jadwal (
  id bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  created_at timestamp with time zone NOT NULL DEFAULT now(),
  hari date,
  tugas text,
  hari_nama character varying,
  siswa_id bigint,
  CONSTRAINT jadwal_pkey PRIMARY KEY (id),
  CONSTRAINT jadwal_siswa_id_fkey FOREIGN KEY (siswa_id) REFERENCES public.siswa(id)
);
CREATE TABLE public.kegiatan (
  id bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  created_at timestamp with time zone NOT NULL DEFAULT now(),
  pilih_tugas text,
  foto text,
  catatan text,
  jadwal_id bigint,
  siswa_id bigint,
  tanggal date DEFAULT CURRENT_DATE,
  status_piket boolean DEFAULT false,
  status_verifikasi text DEFAULT 'Menunggu Verifikasi'::text,
  CONSTRAINT kegiatan_pkey PRIMARY KEY (id),
  CONSTRAINT kegiatan_jadwal_id_fkey FOREIGN KEY (jadwal_id) REFERENCES public.jadwal(id),
  CONSTRAINT kegiatan_siswa_id_fkey FOREIGN KEY (siswa_id) REFERENCES public.siswa(id)
);
CREATE TABLE public.profiles (
  id bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  created_at timestamp with time zone NOT NULL DEFAULT now(),
  nama_profile character varying,
  foto_profile character varying,
  no_telpon character varying,
  email character varying,
  CONSTRAINT profiles_pkey PRIMARY KEY (id)
);
CREATE TABLE public.absensi (
  id bigint NOT NULL DEFAULT nextval('absensi_id_seq'::regclass),
  created_at timestamp with time zone DEFAULT now(),
  siswa_id bigint,
  tanggal date DEFAULT CURRENT_DATE,
  status text DEFAULT 'Hadir'::text,
  waktu text,
  keterangan text,
  CONSTRAINT absensi_pkey PRIMARY KEY (id),
  CONSTRAINT absensi_siswa_id_fkey FOREIGN KEY (siswa_id) REFERENCES public.siswa(id)
);