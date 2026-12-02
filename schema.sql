-- Applied through the Supabase SQL editor. Fictional public demo records only.
begin;
create table public.grove_demo_activity (
 day_index smallint primary key check(day_index between 0 and 6),
 day text not null, steps integer check(steps >= 0), mins integer check(mins >= 0), dist numeric(5,1) check(dist >= 0),
 title text not null, summary text not null, context text not null
);
alter table public.grove_demo_activity enable row level security;
revoke all on public.grove_demo_activity from public, anon, authenticated;
grant select on public.grove_demo_activity to anon, authenticated;
create policy "Read fictional demo activity" on public.grove_demo_activity for select to anon, authenticated using (true);
comment on table public.grove_demo_activity is 'Public fictional sample data only. Never store participant or personal health data here.';
insert into public.grove_demo_activity values
(0,'Monday',6400,34,4.5,'Movement in little moments.','Your recorded movement was spread across the day.','Small walks added up between the other parts of your day.'),
(1,'Tuesday',7200,42,5.0,'An afternoon walk.','Most of today’s recorded movement came from your walk.','An afternoon walk was your main recorded activity.'),
(2,'Wednesday',null,null,null,'A little space in the story.','There is no activity record for this day.','No wearable record is available. We cannot infer how active you were.'),
(3,'Thursday',5100,28,3.6,'Every day has its own rhythm.','Your recorded movement was lighter than Tuesday’s.','Shorter periods of movement were recorded throughout the day.'),
(4,'Friday',7500,46,5.3,'A change of scenery.','You recorded movement in the morning and evening.','Two pockets of recorded movement, with a whole day in between.'),
(5,'Saturday',8900,58,6.2,'A little afternoon adventure.','A longer afternoon walk was part of your day.','Your afternoon walk was the longest recorded activity in this sample week.'),
(6,'Sunday',3200,17,2.2,'Room for a quieter day.','Less movement was recorded than on Saturday.','A short walk was recorded. The numbers do not tell the whole story.');
commit;
