-- Practical demo queries
USE coj_maintenance;

-- 1. View all active maintenance requests
SELECT
    mr.RequestID,
    mr.request_type,
    mr.description,
    mr.status,
    l.suburb,
    a.asset_type
FROM MaintenanceRequest mr
JOIN Location l ON mr.LocationID = l.LocationID
JOIN Asset a ON mr.AssetID = a.AssetID
WHERE mr.status <> 'closed'
ORDER BY mr.date_logged DESC;

-- 2. Workload by worker
SELECT
    w.full_name,
    w.specialization,
    COUNT(wo.OrderID) AS assigned_work_orders
FROM Worker w
LEFT JOIN WorkOrder wo ON w.WorkerID = wo.WorkerID
GROUP BY w.WorkerID, w.full_name, w.specialization
ORDER BY assigned_work_orders DESC;

-- 3. Requests by suburb
SELECT
    l.suburb,
    COUNT(mr.RequestID) AS total_requests
FROM Location l
LEFT JOIN MaintenanceRequest mr
    ON l.LocationID = mr.LocationID
GROUP BY l.LocationID, l.suburb
ORDER BY total_requests DESC;

-- 4. Days open
SELECT
    RequestID,
    request_type,
    status,
    GetDaysOpen(RequestID) AS days_open
FROM MaintenanceRequest
ORDER BY days_open DESC;

-- 5. Stored procedure example
CALL GetOpenRequestsBySuburb('Soweto');

-- 6. Trigger / audit-log demo
UPDATE MaintenanceRequest
SET status = 'in_progress'
WHERE RequestID = 1;

SELECT *
FROM RequestAuditLog
ORDER BY changed_at DESC;

-- 7. Flag overdue work orders
CALL FlagOverdueWorkOrders();

SELECT
    OrderID,
    RequestID,
    WorkerID,
    status,
    estimated_completion
FROM WorkOrder;
