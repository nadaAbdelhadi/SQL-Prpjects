SELECT DISTINCT * FROM [Netflix Dataset];
--Easy level:
--1.Count all records in the dataset.
SELECT COUNT(Show_Id) noOfRec FROM [Netflix Dataset];

--2.List all movies in the database.
SELECT Show_Id, Title FROM [Netflix Dataset] WHERE Category = 'Movie';

--3.Find all distinct countries where Netflix content is available.
SELECT DISTINCT Country FROM [Netflix Dataset] WHERE Country IS NOT NULL;

--4.Show all titles released in 2020.
SELECT DISTINCT Title, Release_Date FROM [Netflix Dataset] WHERE Release_Date BETWEEN '2020-01-01' AND '2020-12-31' 
ORDER BY Release_Date;

--5.Get all shows with rating PG-13.
SELECT Title, Rating FROM [Netflix Dataset] WHERE Rating = 'PG-13';

--6.Find all shows where the title starts with 'A'.
SELECT Title FROM [Netflix Dataset] WHERE Title LIKE 'A%';

--7.Count how many TV shows vs movies are there.
SELECT Category, COUNT(Category) count FROM [Netflix Dataset] GROUP BY Category;

--Intermediate level:
--8.Find the top 5 countries with the most Netflix titles.
SELECT TOP 5 TRIM(value) AS Country, COUNT(*) AS Total_Titles
FROM [Netflix Dataset]
CROSS APPLY STRING_SPLIT(Country, ',')
WHERE Country IS NOT NULL
GROUP BY TRIM(value)
ORDER BY Total_Titles DESC;

--9.List all shows relaeased after 2015 with rating TV-MA
SELECT Title, Release_date, Rating FROM [Netflix Dataset] WHERE Release_Date > '2015-12-31' AND Rating = 'TV-MA' 
ORDER BY Release_date;

--10.Find all directors who have worked with more than 3 Netflix titles.
SELECT Director, COUNT(Title) noOfWorks FROM [Netflix Dataset] GROUP BY Director 
HAVING Director IS NOT NULL And COUNT(Title) > 3 Order by noOfWorks;

--11.Count how many titles were released each year.
SELECT YEAR(TRY_CONVERT(date, Release_date)) year ,COUNT(Title)noOfTitles FROM [Netflix Dataset] 
WHERE Release_date IS NOT NULL GROUP BY YEAR(TRY_CONVERT(date, Release_date)) ORDER BY year;

--12.Find the most common genre (from Type column).
SELECT 
    TRIM(value) AS Genre,
    COUNT(Type) AS Total
FROM [Netflix Dataset]
CROSS APPLY STRING_SPLIT(Type, ',')
GROUP BY TRIM(value)
ORDER BY Total DESC;

--13.Find all shows where the cast includes 'Tom Hanks'.
SELECT Title, Cast FROM [Netflix Dataset] WHERE Cast LIKE '%Tom Hanks%';

--14.Show all movies longer than 100 minutes.
SELECT Title, Duration FROM [Netflix Dataset] 
WHERE Category = 'Movie' AND LEFT(Duration, CHARINDEX(' ', Duration) - 1) > 100 ORDER BY Duration;

--Advanced level:
--15.Find the top 3 actors who appear in the most Netflix titles.
SELECT TOP 3
    TRIM(value) AS Actor,
    COUNT(Cast) AS total_occurances
FROM [Netflix Dataset]
CROSS APPLY STRING_SPLIT(Cast, ',')
GROUP BY TRIM(value)
ORDER BY total_occurances DESC;

--16.Find all shows with multiple genres
SELECT Title, Type
FROM [Netflix Dataset]
WHERE LEN(Type) - LEN(REPLACE(Type, ',', '')) + 1 > 1;

--17.Find the country with the highest average movie duration.
SELECT TOP 1
Country, AVG(CAST(LEFT(Duration, CHARINDEX(' ', Duration) - 1)AS INT)) avgDuration FROM [Netflix Dataset] 
WHERE Category = 'Movie' GROUP BY Country ORDER BY avgDuration DESC;

--18.For each year, find the most popular rating.
SELECT * FROM
(SELECT I.years, I.Rating, ROW_NUMBER()OVER(PARTITION BY years ORDER BY ratingCount) AS RN
FROM
(SELECT YEAR(Release_date) AS years, Rating, COUNT(Rating) ratingCount FROM [Netflix Dataset] 
WHERE Release_Date IS NOT NULL AND Rating IS NOT NULL
GROUP BY YEAR(Release_date), Rating) I) J
WHERE J.RN = 1;

--19.List all shows released in the same year as 'Stranger Things'.
SELECT Title, YEAR(Release_Date) year FROM [Netflix Dataset] WHERE YEAR(Release_Date) = 
(SELECT YEAR(Release_Date) FROM [Netflix Dataset] WHERE Title = 'Stranger Things');

--20.Find TV shows with more than 3 seasons.
SELECT Title, Duration FROM [Netflix Dataset] WHERE Category = 'TV Show' AND Duration LIKE '%Season%' 
AND CAST(LEFT(Duration, CHARINDEX(' ', Duration) - 1)AS INT) > 3 
ORDER BY CAST(LEFT(Duration, CHARINDEX(' ', Duration) - 1)AS INT);
