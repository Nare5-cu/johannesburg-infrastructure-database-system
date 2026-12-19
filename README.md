# Johannesburg Infrastructure Maintenance Database

A practical database portfolio project showing how I designed and implemented a maintenance data system for urban infrastructure such as potholes, water pipes and streetlights.

**Built during my Bachelor of Engineering Technology in Computer Engineering at CPUT.**

## What this project demonstrates

- Relational database design with MySQL
- Primary and foreign key relationships
- Stored procedures and functions
- Triggers and audit logging
- Cursor-based processing
- Scheduled database events
- Sample maintenance data and reporting queries
- Graph modelling with Neo4j and Cypher
- Flexible document modelling with MongoDB

## Tech stack

`MySQL` · `SQL` · `MongoDB` · `Neo4j` · `Cypher` · `Draw.io`

## Project scenario

The system models maintenance operations for City of Johannesburg infrastructure.

It tracks:

- Locations
- Infrastructure assets
- Departments
- Workers
- Maintenance requests
- Work orders
- Request status history

The relational database handles structured operational data, MongoDB demonstrates how flexible complaint data can be represented, and Neo4j models relationships between infrastructure assets, workers and departments.

## Repository structure

```text
mysql/
  schema.sql
  sample_data.sql
  routines.sql
  demo_queries.sql

neo4j/
  graph_setup.cypher
  demo_queries.cypher

mongodb/
  example_maintenance_request.json

docs/
  Johannesburg_Infrastructure_Database_Report.pdf
```

## Run the MySQL demo

Run the files in this order:

```sql
SOURCE mysql/schema.sql;
SOURCE mysql/sample_data.sql;
SOURCE mysql/routines.sql;
SOURCE mysql/demo_queries.sql;
```

The demo includes example Johannesburg locations, assets, maintenance requests, workers and work orders.

### Examples of functionality

Log a maintenance request:

```sql
CALL LogMaintenanceRequest(
  'pothole',
  'Large pothole reported on Main Road',
  3,
  3
);
```

Find open requests by suburb:

```sql
CALL GetOpenRequestsBySuburb('Soweto');
```

Flag overdue work orders:

```sql
CALL FlagOverdueWorkOrders();
```

Calculate how long requests have been open:

```sql
SELECT
    RequestID,
    request_type,
    status,
    GetDaysOpen(RequestID) AS days_open
FROM MaintenanceRequest;
```

## Neo4j example

Find infrastructure near a critical asset:

```cypher
MATCH (critical:Asset {condition:'critical'})<-[:NEAR]-(nearby:Asset)
RETURN critical.type AS critical_asset,
       critical.suburb,
       nearby.type AS nearby_asset,
       nearby.condition;
```

## MongoDB example

The `mongodb` folder includes a sample maintenance-request document showing how flexible information such as GPS coordinates, images, citizen notes and technician updates can be stored without changing a fixed relational schema.

## Skills demonstrated

**Database Design · SQL · MySQL · MongoDB · Neo4j · Cypher · Data Modelling · Stored Procedures · Triggers · Audit Logging · Database Automation · Querying**

## Supporting documentation

The original project report is included in the `docs` folder for additional technical detail.
