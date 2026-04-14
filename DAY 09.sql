create database subquery;
use subquery;
show tables;
select * from directors;
select * from movies1;
select * from moviedirectors;

##find movie names having maximum rating
select title, rating from movies1 where rating=(select max(rating) from movies1);

##find movies directed by Christopher Nolan
select title from movies1 where movie_id in (select movie_id from moviedirectors where director_id=(select director_id from directors where director_name="Christopher Nolan"));

##find movies released after average release year 
select title, year from movies1 where year>(select avg(year) from movies1);

##find directors who directed more than 1 movie
select director_name from directors where director_id in
(select director_id from moviedirectors 
group by director_id
having count(movie_id)>1);

##find movies which has been directed after 2010
select title, year from movies1 where year>2010;

##find all movies from director_id=1
select title from movies1
where movie_id in (select movie_id from moviedirectors where director_id in(select director_id=1 from moviedirectors));

##find the name of director who has directed joker movie
select director_name from directors where director_id=
(select director_id from moviedirectors where movie_id=
(select movie_id from movies1 where title="joker"));

##find all movies who has got less rating than avtar movie
select rating, title from movies1 where rating<7.8;

##by subquery
select title, rating from movies1 where rating<
(select rating from movies1 where title ="Avatar");