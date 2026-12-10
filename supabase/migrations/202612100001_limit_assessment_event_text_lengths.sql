-- Bounds client-supplied text so one account cannot store oversized rows.
-- App-generated values are far shorter: assessment_<uuid>, q_0001, session_<base36>.

begin;

alter table public.assessment_events
  add constraint assessment_events_id_max_length
    check (length(id) <= 128),
  add constraint assessment_events_question_id_max_length
    check (length(question_id) <= 64),
  add constraint assessment_events_session_id_max_length
    check (session_id is null or length(session_id) <= 128);

commit;
