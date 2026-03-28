--This query shows how the review rating from users affects revenue:
SELECT 
  CASE 
    WHEN Rating_value >= 4.5 THEN '4.5 - 5.0'
    WHEN Rating_value >= 4.0 THEN '4.0 - 4.4'
    WHEN Rating_value >= 3.5 THEN '3.5 - 3.9'
    ELSE 'Menor a 3.5'
  END AS rating_group,
  AVG(TTM_revenue) AS avg_revenue
FROM listings
WHERE Country = 'France'
GROUP BY rating_group
ORDER BY avg_revenue DESC;

--This query shows the impact of the number of photos, photos between 30-49 are the most profitable option:  
SELECT 
  CASE 
    WHEN photos_count >= 50 THEN '50+'
    WHEN photos_count >= 30 THEN '30-49'
    WHEN photos_count >= 15 THEN '15-29'
    WHEN photos_count >= 5 THEN '5-14'
    ELSE '0-4'
  END AS photo_group,
  AVG(TTM_reserved_days) AS avg_reserved_days
FROM listings
WHERE Country = 'France'
GROUP BY photo_group
ORDER BY avg_reserved_days DESC;

--This query shows how the number of reviews is strongly correleated with more revenue:
SELECT 
  CASE 
    WHEN num_reviews  >= 100 THEN '100+'
    WHEN num_reviews  >= 50 THEN '50-99'
    WHEN num_reviews  >= 25 THEN '25-49'
    WHEN num_reviews  >= 5 THEN '5-25'
    ELSE '0-4'
  END AS review_group,
  AVG(TTM_revenue) AS avg_revenue
FROM listings
WHERE Country = 'France'
GROUP BY review_group 
ORDER BY avg_revenue DESC;

--This query show how Houses are more profitable vs Private rooms: 
SELECT 
  room_type, 
  AVG(TTM_revenue) AS avg_revenue,
  COUNT(*) AS total_listings
FROM listings
WHERE room_type IN ('private_room', 'entire_home') AND  country = 'France'
GROUP BY room_type 
ORDER BY avg_revenue DESC;