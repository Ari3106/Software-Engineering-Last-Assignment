// Question 3 - Part 5: graph visualization
// Run this by itself and switch Neo4j/Aura to Graph view.

MATCH (n:Integer)
WHERE n.value IN [7,15,30,49,105]
OPTIONAL MATCH (n)-[factorRel:HAS_FACTOR]->(p:Prime)
OPTIONAL MATCH (n)-[classRel:CLASSIFIED_AS]->(c:Classification)
RETURN n, factorRel, p, classRel, c;
