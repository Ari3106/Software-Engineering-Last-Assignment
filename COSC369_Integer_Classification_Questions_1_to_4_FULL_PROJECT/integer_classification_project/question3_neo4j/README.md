# Question 3 - Neo4j

Run the Cypher files in this order in Neo4j Aura Query or Neo4j Browser:

1. `01_schema.cypher`
2. `02_load_data.cypher`
3. `03_classify.cypher`
4. Run individual statements from `04_queries.cypher`
5. Run `05_visualization.cypher` and switch to Graph view

The graph contains:
- `Integer` nodes
- `Prime` nodes
- `Classification` nodes
- `HAS_FACTOR` relationships with an `exponent` property
- `CLASSIFIED_AS` relationships

`05_visualization.cypher` displays five integers as required.
