// Question 3 - Part 4: tabular result queries
// Run each query separately.

// All integers and all classes
MATCH (n:Integer)
OPTIONAL MATCH (n)-[:CLASSIFIED_AS]->(c:Classification)
RETURN n.value AS integer, collect(c.name) AS classifications
ORDER BY integer;

// Prime
MATCH (n:Integer)-[:CLASSIFIED_AS]->(:Classification {name:'Prime'})
RETURN n.value AS prime ORDER BY prime;

// Prime Power
MATCH (n:Integer)-[:CLASSIFIED_AS]->(:Classification {name:'Prime Power'})
RETURN n.value AS prime_power ORDER BY prime_power;

// Semiprime
MATCH (n:Integer)-[:CLASSIFIED_AS]->(:Classification {name:'Semiprime'})
RETURN n.value AS semiprime ORDER BY semiprime;

// Sphenic
MATCH (n:Integer)-[:CLASSIFIED_AS]->(:Classification {name:'Sphenic'})
RETURN n.value AS sphenic ORDER BY sphenic;

// Square-Free
MATCH (n:Integer)-[:CLASSIFIED_AS]->(:Classification {name:'Square-Free'})
RETURN n.value AS square_free ORDER BY square_free;
