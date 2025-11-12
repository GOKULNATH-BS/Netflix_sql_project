drop table if exists netflix;
create table netflix (show_id varchar(7),
type varchar(80),	
title varchar(250),	
director varchar(250),	
casts varchar(1000),	
country varchar(250),	
date_added varchar(80),	
release_year int,	
rating varchar(50),
duration varchar(15),
listed_in varchar(150),
description varchar(250)
);
select * from netflix;
--separated types 
select distinct type from netflix; 
--count the number of movies vs shows
select type,count (*) from netflix group by type; 
--find the most common ratings for movies vs tvshows
select type,rating,count (*) from netflix group by 1,2 order by 3 desc;
select type,rating,count (*), rank() over(partition by type order by count(*)desc) as ranking from netflix group by 1,2 order by 3 desc;
--list all movies released in 2020
select * from netflix where type = 'Movie' and release_year= 2020;
--find top 5 countries with the most content on netflix
select country,count(show_id) as total_content from netflix group by 1;
--separate country names 
select unnest(string_to_array(country,','))as new_country ,count(show_id) as total_content from netflix group by 1;
--identify the longest movies?
select * from netflix where type='Movie' and duration =(select max (duration) from netflix);
--find the content added the last 5 years
select * from netflix where date_added >= current_date - interval '5 year';
select current_date - interval '5 year';
select * ,TO_DATE(date_added, 'Month DD,YYYY') from netflix;
--find the all movies directed by rajiv chilaka
select * from netflix where director like '%Rajiv Chilaka%';
--find all the movies had or more than 5 seasons
select *, split_part(duration,'',1) as sessions from netflix where type='TV Show';
--categories the content based on the presence of keywords'kill' and 'violence' in the description field. Label content containing these keywords as 'Bad' and all other content as 'good'.Count how many items fall into each category.
select *, case when description ILIKE '%kill%' or description ILIKE '%violence%' then 'BAD CONTENT'
else 'GOOD CONTENT' end category from netflix;
--count the GOOD VS BAD
with new_table as (select *, case when description ILIKE '%kill%' or description ILIKE '%violence%' then 'BAD CONTENT'
else 'GOOD CONTENT' end category from netflix) select category, count (*) as total_content from new_table group by 1; 