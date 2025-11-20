USE mangomusic;

SELECT 
DATE_FORMAT(signup_date, '%Y-%m') AS signup_month,
COUNT(DISTINCT user_id) AS new_users,
SUM(CASE WHEN subscription_type = 'free' THEN 1 ELSE 0 END) AS free_signups,
SUM(CASE WHEN subscription_type = 'premium' THEN 1 ELSE 0 END) AS premium_signups
FROM users
WHERE signup_date >= DATE_SUB(CURDATE(), INTERVAL 12 MONTH)
GROUP BY signup_month
ORDER BY signup_month ASC;
