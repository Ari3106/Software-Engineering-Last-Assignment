// Question 3 - Part 2: integer and prime-factor graph data

UNWIND [
    {n:7, p:7, e:1},
    {n:12, p:2, e:2},
    {n:12, p:3, e:1},
    {n:15, p:3, e:1},
    {n:15, p:5, e:1},
    {n:16, p:2, e:4},
    {n:27, p:3, e:3},
    {n:30, p:2, e:1},
    {n:30, p:3, e:1},
    {n:30, p:5, e:1},
    {n:36, p:2, e:2},
    {n:36, p:3, e:2},
    {n:42, p:2, e:1},
    {n:42, p:3, e:1},
    {n:42, p:7, e:1},
    {n:49, p:7, e:2},
    {n:60, p:2, e:2},
    {n:60, p:3, e:1},
    {n:60, p:5, e:1},
    {n:66, p:2, e:1},
    {n:66, p:3, e:1},
    {n:66, p:11, e:1},
    {n:70, p:2, e:1},
    {n:70, p:5, e:1},
    {n:70, p:7, e:1},
    {n:77, p:7, e:1},
    {n:77, p:11, e:1},
    {n:105, p:3, e:1},
    {n:105, p:5, e:1},
    {n:105, p:7, e:1},
    {n:121, p:11, e:2}
] AS row
MERGE (n:Integer {value:row.n})
MERGE (p:Prime {value:row.p})
MERGE (n)-[r:HAS_FACTOR]->(p)
SET r.exponent = row.e;
