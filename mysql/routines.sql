-- Database programming features
USE coj_maintenance;

DELIMITER //

CREATE PROCEDURE LogMaintenanceRequest(
    IN p_type VARCHAR(100),
    IN p_desc TEXT,
    IN p_assetID INT,
    IN p_locationID INT
)
BEGIN
    INSERT INTO MaintenanceRequest (
        request_type,
        description,
        AssetID,
        LocationID
    )
    VALUES (
        p_type,
        p_desc,
        p_assetID,
        p_locationID
    );

    SELECT LAST_INSERT_ID() AS new_request_id;
END //

CREATE PROCEDURE GetOpenRequestsBySuburb(
    IN p_suburb VARCHAR(100)
)
BEGIN
    SELECT
        mr.RequestID,
        mr.request_type,
        mr.description,
        mr.status,
        l.suburb,
        l.ward
    FROM MaintenanceRequest mr
    JOIN Location l
        ON mr.LocationID = l.LocationID
    WHERE mr.status = 'open'
      AND l.suburb = p_suburb;
END //

CREATE PROCEDURE FlagOverdueWorkOrders()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_id INT;
    DECLARE v_req INT;

    DECLARE cur CURSOR FOR
        SELECT OrderID, RequestID
        FROM WorkOrder
        WHERE estimated_completion < CURDATE()
          AND actual_completion IS NULL;

    DECLARE CONTINUE HANDLER
        FOR NOT FOUND SET done = TRUE;

    OPEN cur;

    fetch_loop: LOOP
        FETCH cur INTO v_id, v_req;

        IF done THEN
            LEAVE fetch_loop;
        END IF;

        UPDATE WorkOrder
        SET status = 'overdue'
        WHERE OrderID = v_id;
    END LOOP;

    CLOSE cur;
END //

CREATE FUNCTION GetDaysOpen(
    p_requestID INT
)
RETURNS INT DETERMINISTIC
BEGIN
    DECLARE days INT;

    SELECT DATEDIFF(
        IFNULL(date_closed, NOW()),
        date_logged
    )
    INTO days
    FROM MaintenanceRequest
    WHERE RequestID = p_requestID;

    RETURN days;
END //

CREATE TRIGGER BeforeRequestInsert
BEFORE INSERT ON MaintenanceRequest
FOR EACH ROW
BEGIN
    IF NEW.request_type NOT IN
       ('pothole','pipe','streetlight','road','stormwater','other')
    THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid request_type value.';
    END IF;
END //

CREATE TRIGGER AfterRequestStatusChange
AFTER UPDATE ON MaintenanceRequest
FOR EACH ROW
BEGIN
    IF OLD.status != NEW.status THEN
        INSERT INTO RequestAuditLog (
            RequestID,
            old_status,
            new_status
        )
        VALUES (
            NEW.RequestID,
            OLD.status,
            NEW.status
        );
    END IF;
END //

DELIMITER ;

-- Optional scheduled automation.
-- The MySQL Event Scheduler must be enabled by an administrator/server owner.

CREATE EVENT AutoCloseResolvedRequests
ON SCHEDULE EVERY 1 DAY
STARTS CURRENT_TIMESTAMP
DO
    UPDATE MaintenanceRequest
    SET status = 'closed',
        date_closed = NOW()
    WHERE status = 'resolved'
      AND date_logged < DATE_SUB(NOW(), INTERVAL 7 DAY);
