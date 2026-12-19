// Portfolio graph demo
// Neo4j / Cypher

CREATE (a1:Asset {
    id: 1,
    type: 'streetlight',
    suburb: 'Sandton',
    condition: 'poor'
});

CREATE (a2:Asset {
    id: 2,
    type: 'pipe',
    suburb: 'Sandton',
    condition: 'critical'
});

CREATE (a3:Asset {
    id: 3,
    type: 'pothole',
    suburb: 'Alexandra',
    condition: 'fair'
});

CREATE (w1:Worker {
    id: 1,
    name: 'T. Nkosi',
    specialization: 'electrical'
});

CREATE (w2:Worker {
    id: 2,
    name: 'S. Dlamini',
    specialization: 'plumbing'
});

CREATE (d1:Department {
    name: 'Water and Sanitation'
});

CREATE (d2:Department {
    name: 'City Power'
});

MATCH (w:Worker {id:1}), (a:Asset {id:1})
CREATE (w)-[:ASSIGNED_TO]->(a);

MATCH (w:Worker {id:2}), (a:Asset {id:2})
CREATE (w)-[:ASSIGNED_TO]->(a);

MATCH (a1:Asset {id:1}), (a2:Asset {id:2})
CREATE (a1)-[:NEAR]->(a2);

MATCH (a:Asset {id:2}), (d:Department {name:'Water and Sanitation'})
CREATE (a)-[:MANAGED_BY]->(d);

MATCH (a:Asset {id:1}), (d:Department {name:'City Power'})
CREATE (a)-[:MANAGED_BY]->(d);
