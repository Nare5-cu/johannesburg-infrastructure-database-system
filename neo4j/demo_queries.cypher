// Neo4j demo queries

// 1. Find assets assigned to a worker
MATCH (w:Worker)-[:ASSIGNED_TO]->(a:Asset)
RETURN
    w.name AS worker,
    w.specialization,
    a.type AS asset,
    a.suburb,
    a.condition;

// 2. Find assets near a critical asset
MATCH (critical:Asset {condition:'critical'})<-[:NEAR]-(nearby:Asset)
RETURN
    critical.type AS critical_asset,
    critical.suburb,
    nearby.type AS nearby_asset,
    nearby.condition;

// 3. View assets and responsible departments
MATCH (a:Asset)-[:MANAGED_BY]->(d:Department)
RETURN
    a.type AS asset,
    a.suburb,
    a.condition,
    d.name AS department;
