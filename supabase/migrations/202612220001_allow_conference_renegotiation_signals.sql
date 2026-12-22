-- RATEL WAVES: allow renegotiation messages used when relaying conference participants.
alter table public.rtc_signals drop constraint if exists rtc_signals_signal_type_check;
alter table public.rtc_signals add constraint rtc_signals_signal_type_check
check (signal_type = any (array[
  'offer','answer','ice','hangup','reject',
  'renegotiate_offer','renegotiate_answer'
]::text[]));
