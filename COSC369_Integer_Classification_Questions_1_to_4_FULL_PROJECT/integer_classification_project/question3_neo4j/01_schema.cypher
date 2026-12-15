// Question 3 - Part 1: constraints and classification nodes

CREATE CONSTRAINT integer_value IF NOT EXISTS
FOR (n:Integer) REQUIRE n.value IS UNIQUE;

CREATE CONSTRAINT prime_value IF NOT EXISTS
FOR (p:Prime) REQUIRE p.value IS UNIQUE;

CREATE CONSTRAINT classification_name IF NOT EXISTS
FOR (c:Classification) REQUIRE c.name IS UNIQUE;

UNWIND ['Prime','Prime Power','Semiprime','Sphenic','Square-Free'] AS category
MERGE (:Classification {name:category});
