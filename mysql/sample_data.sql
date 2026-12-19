-- Portfolio demo data
USE coj_maintenance;

INSERT INTO Location (suburb, ward, latitude, longitude) VALUES
('Soweto', 'Ward 22', -26.2485, 27.8540),
('Sandton', 'Ward 103', -26.1076, 28.0567),
('Alexandra', 'Ward 105', -26.1052, 28.0984),
('Roodepoort', 'Ward 84', -26.1625, 27.8725);

INSERT INTO Department (dept_name, manager_name, contact_email) VALUES
('Roads and Stormwater', 'N. Mokoena', 'roads@example.org'),
('Water and Sanitation', 'P. Dlamini', 'water@example.org'),
('City Power', 'T. Nkosi', 'power@example.org');

INSERT INTO Worker (full_name, specialization, contact_number, DeptID) VALUES
('L. Mokoena', 'Road maintenance', '0110000001', 1),
('S. Dlamini', 'Plumbing', '0110000002', 2),
('T. Nkosi', 'Electrical', '0110000003', 3),
('K. Molefe', 'Stormwater', '0110000004', 1);

INSERT INTO Asset (asset_type, condition_status, LocationID, last_inspected) VALUES
('road', 'poor', 1, '2026-04-15'),
('pipe', 'critical', 2, '2026-04-10'),
('streetlight', 'poor', 3, '2026-04-12'),
('stormwater', 'fair', 4, '2026-04-20');

INSERT INTO MaintenanceRequest
(request_type, description, status, date_logged, AssetID, LocationID)
VALUES
('road', 'Large pothole affecting traffic flow', 'open', '2026-05-01 08:30:00', 1, 1),
('pipe', 'Burst water pipe causing flooding', 'in_progress', '2026-05-02 09:15:00', 2, 2),
('streetlight', 'Streetlight not working near intersection', 'open', '2026-05-03 18:40:00', 3, 3),
('stormwater', 'Blocked stormwater drain', 'resolved', '2026-04-20 11:00:00', 4, 4);

INSERT INTO WorkOrder
(RequestID, WorkerID, status, start_date, estimated_completion, actual_completion)
VALUES
(1, 1, 'assigned', '2026-05-01', '2026-05-05', NULL),
(2, 2, 'in_progress', '2026-05-02', '2026-05-04', NULL),
(3, 3, 'assigned', '2026-05-03', '2026-05-08', NULL),
(4, 4, 'completed', '2026-04-20', '2026-04-22', '2026-04-22');
