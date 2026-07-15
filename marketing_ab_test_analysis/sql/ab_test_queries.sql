
-- schema name is marketing_ab_test
USE marketing_ab_test;

CREATE TABLE marketing_abs
  (
     user_id       INT PRIMARY KEY,
     test_group    VARCHAR(25),
     converted     VARCHAR(10),
     total_ads     INT,
     most_ads_day  VARCHAR(25),
     most_ads_hour INT
  );

SELECT *
FROM   marketing_ab;

-- the conversion of Converted column datatype to boolean
ALTER TABLE marketing_ab
  ADD COLUMN converted_bool BOOLEAN;

UPDATE marketing_ab
SET    converted_bool = ( converted = 'true' );

ALTER TABLE marketing_ab
  DROP COLUMN converted;

ALTER TABLE marketing_ab
  CHANGE converted_bool converted BOOLEAN;


-- checking group sizes
SELECT test_group,
       Count(*)
FROM   marketing_ab
GROUP  BY test_group;

-- checking for missing data
SELECT Sum(CASE
             WHEN user_id IS NULL THEN 1
             ELSE 0
           end) AS missing_userid,
       Sum(CASE
             WHEN test_group IS NULL THEN 1
             ELSE 0
           end),
       Sum(CASE
             WHEN converted IS NULL THEN 1
             ELSE 0
           end)
FROM   marketing_ab;



-- conversion rates of both groups
SELECT test_group,
       Count(*)                        AS total_users,
       Sum(converted)                  AS total_conversions,
       Sum(converted) / Count(*) * 100 AS conversion_rate
FROM   marketing_ab
GROUP  BY test_group; 

