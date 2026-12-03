use world;
select * from country limit 5;
desc country;
desc city;

select * from city  where countrycode='ind';

select count(*) from city where countrycode='ind';

select countrycode,count(*)as no_city_count from city group by countrycode;

select countrycode,count(*) as highest_city_count from city group by countrycode
order by highest_city_count  desc limit 1;

select countrycode,count(*) as single_city_count from city group by countrycode
having count(*)=1 order by single_city_count;

select countrycode,count(*) as city_count_2 from city group by countrycode
having count(*)>=2 order by countrycode;

