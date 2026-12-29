alter table public.attendances
  drop constraint if exists attendances_status_check;

alter table public.attendances
  add constraint attendances_status_check
  check (status in ('TEPAT_WAKTU', 'TERLAMBAT', 'LEBIH_ISTIRAHAT', 'NORMAL', 'LEMBUR'));
