-- Reset progress: a signed-in user may permanently delete their own assessment
-- events. Rows are still never updated, and no user can touch another user's rows.

begin;

grant delete on table public.assessment_events to authenticated;

create policy assessment_events_delete_own
  on public.assessment_events
  for delete
  to authenticated
  using (
    (select auth.uid()) is not null
    and user_id = (select auth.uid())
  );

comment on table public.assessment_events is
  'User-owned AI/ML Interview Deck assessment events. Never updated; owners may delete their own history.';

commit;
