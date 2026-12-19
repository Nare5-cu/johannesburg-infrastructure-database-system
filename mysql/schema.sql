-- Johannesburg Infrastructure Maintenance Database
-- Relational schema

DROP DATABASE IF EXISTS coj_maintenance;
CREATE DATABASE coj_maintenance;
USE coj_maintenance;

CREATE TABLE Location (
    LocationID INT AUTO_INCREMENT PRIMARY KEY,
    suburb VARCHAR(100) NOT NULL,
    ward VARCHAR(100),
    latitude DECIMAL(9,6),
    longitude DECIMAL(9,6)
);

CREATE TABLE Asset (
    AssetID INT AUTO_INCREMENT PRIMARY KEY,
    asset_type VARCHAR(45) NOT NULL,
    condition_status VARCHAR(45) DEFAULT 'fair',
    LocationID INT,
    last_inspected DATE,
    CONSTRAINT fk_asset_location
        FOREIGN KEY (LocationID) REFERENCES Location(LocationID)
);

CREATE TABLE Department (
    DeptID INT AUTO_INCREMENT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_name VARCHAR(100),
    contact_email VARCHAR(100)
);

CREATE TABLE Worker (
    WorkerID INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100),
    contact_number VARCHAR(15),
    DeptID INT,
    CONSTRAINT fk_worker_department
        FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

CREATE TABLE MaintenanceRequest (
    RequestID INT AUTO_INCREMENT PRIMARY KEY,
    request_type VARCHAR(100) NOT NULL,
    description TEXT,
    status VARCHAR(45) DEFAULT 'open',
    date_logged DATETIME DEFAULT CURRENT_TIMESTAMP,
    date_closed DATETIME,
    AssetID INT,
    LocationID INT,
    CONSTRAINT fk_request_asset
        FOREIGN KEY (AssetID) REFERENCES Asset(AssetID),
    CONSTRAINT fk_request_location
        FOREIGN KEY (LocationID) REFERENCES Location(LocationID)
);

CREATE TABLE WorkOrder (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    RequestID INT,
    WorkerID INT,
    status VARCHAR(45) DEFAULT 'assigned',
    start_date DATE,
    estimated_completion DATE,
    actual_completion DATE,
    CONSTRAINT fk_workorder_request
        FOREIGN KEY (RequestID) REFERENCES MaintenanceRequest(RequestID),
    CONSTRAINT fk_workorder_worker
        FOREIGN KEY (WorkerID) REFERENCES Worker(WorkerID)
);

CREATE TABLE RequestAuditLog (
    LogID INT AUTO_INCREMENT PRIMARY KEY,
    RequestID INT,
    old_status VARCHAR(50),
    new_status VARCHAR(50),
    changed_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
