CREATE TABLE book (id INTEGER PRIMARY KEY, title TEXT, genre TEXT, price REAL);
CREATE TABLE sale (id INTEGER PRIMARY KEY, book_id INTEGER REFERENCES book(id), qty INTEGER, sold_on TEXT);
INSERT INTO book VALUES (1,'Dune','scifi',12.5),(2,'Emma','classic',8),(3,'Neuromancer','scifi',10),(4,'Persuasion','classic',7.5),(5,'Kindred','scifi',11);
INSERT INTO sale VALUES
 (1,1,3,'2026-10-01'),(2,2,1,'2026-10-01'),(3,3,2,'2026-10-02'),(4,1,4,'2026-10-05'),
 (5,5,2,'2026-10-06'),(6,4,5,'2026-10-07'),(7,2,2,'2026-10-09'),(8,1,1,'2026-10-12'),(9,3,6,'2026-10-14');
