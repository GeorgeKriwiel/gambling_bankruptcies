drop table if exists bankruptcies;
create table raw_bankruptcies(
  date varchar(10),
  circuit bpchar,
  district bpchar,
  total_all_chapters int,
  total_chapter_7 int,
  total_chapter_11 int,
  total_chapter_12 int,
  total_chapter_13 int,
  total_other_chapters int,
  business_total int,
  business_chapter_7 int,
  business_chapter_11 int,
  business_chapter_12 int,
  business_chapter_13 int,
  business_other int,
  nonbusiness_total int,
  nonbusiness_chapter_7 int,
  nonbusiness_chapter_11 int,
  nonbusiness_chapter_13 int
)

copy raw_bankruptcies
FROM '/tmp/merged.csv'
WITH (FORMAT CSV, HEADER);









