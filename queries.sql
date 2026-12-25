-- 1. Which tickets are still waiting, oldest first?
SELECT t.id, c.name, t.subject, t.status, t.opened_on
FROM tickets t JOIN customers c ON c.id = t.customer_id
WHERE t.status <> 'solved'
ORDER BY t.opened_on;

-- 2. How many tickets did each customer open?
SELECT c.name, COUNT(t.id) AS total
FROM customers c LEFT JOIN tickets t ON t.customer_id = c.id
GROUP BY c.id, c.name
ORDER BY total DESC, c.name;

-- 3. How many tickets are in each status?
SELECT status, COUNT(*) AS total FROM tickets GROUP BY status ORDER BY status;
