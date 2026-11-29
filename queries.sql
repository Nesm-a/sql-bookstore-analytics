-- revenue per book, ranked inside its genre
SELECT genre, title, revenue, RANK() OVER (PARTITION BY genre ORDER BY revenue DESC) AS genre_rank
FROM (SELECT b.genre, b.title, SUM(s.qty * b.price) AS revenue
      FROM book b JOIN sale s ON s.book_id = b.id GROUP BY b.id)
ORDER BY genre, genre_rank;

-- running total of revenue by day
SELECT sold_on, day_revenue, SUM(day_revenue) OVER (ORDER BY sold_on) AS running_total
FROM (SELECT s.sold_on, SUM(s.qty * b.price) AS day_revenue
      FROM sale s JOIN book b ON b.id = s.book_id GROUP BY s.sold_on);

-- books that never sold
SELECT title FROM book WHERE id NOT IN (SELECT book_id FROM sale);
