// Question 3 - Part 3: derive classification relationships

MATCH (:Integer)-[r:CLASSIFIED_AS]->(:Classification)
DELETE r;

// Prime
MATCH (n:Integer)-[r:HAS_FACTOR]->(p:Prime)
WITH n, count(r) AS factorCount,
     collect(p.value) AS primes,
     collect(r.exponent) AS exponents
WHERE factorCount = 1
  AND primes[0] = n.value
  AND exponents[0] = 1
MATCH (c:Classification {name:'Prime'})
MERGE (n)-[:CLASSIFIED_AS]->(c);

// Prime Power
MATCH (n:Integer)-[r:HAS_FACTOR]->(:Prime)
WITH n, count(r) AS factorCount, max(r.exponent) AS maxExponent
WHERE factorCount = 1 AND maxExponent >= 2
MATCH (c:Classification {name:'Prime Power'})
MERGE (n)-[:CLASSIFIED_AS]->(c);

// Semiprime
MATCH (n:Integer)-[r:HAS_FACTOR]->(:Prime)
WITH n, sum(r.exponent) AS totalMultiplicity
WHERE totalMultiplicity = 2
MATCH (c:Classification {name:'Semiprime'})
MERGE (n)-[:CLASSIFIED_AS]->(c);

// Square-Free
MATCH (n:Integer)-[r:HAS_FACTOR]->(:Prime)
WITH n, max(r.exponent) AS maxExponent
WHERE maxExponent = 1
MATCH (c:Classification {name:'Square-Free'})
MERGE (n)-[:CLASSIFIED_AS]->(c);

// Sphenic
MATCH (n:Integer)-[r:HAS_FACTOR]->(:Prime)
WITH n, count(r) AS factorCount, max(r.exponent) AS maxExponent
WHERE factorCount = 3 AND maxExponent = 1
MATCH (c:Classification {name:'Sphenic'})
MERGE (n)-[:CLASSIFIED_AS]->(c);
