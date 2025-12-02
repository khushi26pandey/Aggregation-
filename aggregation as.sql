use world;
## Q1- count how many cities are there in each country
select countrycode, count(name) as city_count from city group by countrycode;

##Q2- display all continent having more than 30 countries 

select continent , count(name) as country_count from country 
group by continent having count(name) > 30;

## Q3- List regions whose total population exceeds 200 million

SELECT Region, SUM(Population) AS Total_Population
FROM country
GROUP BY Region
HAVING SUM(Population) > 200000000;

##Q4- Find the top 5 continents by average GNP per country

SELECT Continent, AVG(GNP) AS Avg_GNP
FROM country
GROUP BY Continent
ORDER BY Avg_GNP DESC
LIMIT 5;

##Q5- : Find the total number of official languages spoken in each continent

SELECT c.Continent, COUNT(DISTINCT cl.Language) AS Official_Languages
FROM country c
JOIN countrylanguage cl ON c.Code = cl.CountryCode
WHERE cl.IsOfficial = 'T'
GROUP BY c.Continent;

##Q6- Find the maximum and minimum GNP for each continent

SELECT Continent, MAX(GNP) AS Max_GNP, MIN(GNP) AS Min_GNP
FROM country
GROUP BY Continent;

##Q7- Find the country with the highest average city population

SELECT co.Name AS Country, AVG(ci.Population) AS Avg_City_Pop
FROM city ci
JOIN country co ON ci.CountryCode = co.Code
GROUP BY co.Name
ORDER BY Avg_City_Pop DESC
LIMIT 1;

##Q8- List continents where the average city population is greater than 200,000

SELECT co.Continent, AVG(ci.Population) AS Avg_City_Pop
FROM city ci
JOIN country co ON ci.CountryCode = co.Code
GROUP BY co.Continent
HAVING AVG(ci.Population) > 200000;

##Q9- Find total population and average life expectancy for each continent, ordered by life expectancy descending

SELECT Continent,
       SUM(Population) AS Total_Population,
       AVG(LifeExpectancy) AS Avg_Life_Expectancy
FROM country
GROUP BY Continent
ORDER BY Avg_Life_Expectancy DESC;

##Q10- Top 3 continents with highest average life expectancy (only where total population > 200 million)

SELECT Continent,
       SUM(Population) AS Total_Population,
       AVG(LifeExpectancy) AS Avg_Life_Expectancy
FROM country
GROUP BY Continent
HAVING SUM(Population) > 200000000
ORDER BY Avg_Life_Expectancy DESC
LIMIT 3;








