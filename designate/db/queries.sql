-- name: zoneGetAll :many
SELECT id, name, tenant_id, status, type
FROM zones
WHERE deleted = '0';

-- name: recordsetCountByZone :many
SELECT
    z.id AS zone_id,
    z.name AS zone_name,
    z.tenant_id,
    COUNT(rs.id) AS recordset_count
FROM zones z
LEFT JOIN recordsets rs ON rs.zone_id = z.id
WHERE z.deleted = '0'
GROUP BY z.id, z.name, z.tenant_id;

-- name: recordsetGetAllWithStatus :many
SELECT
    rs.id,
    rs.name,
    rs.type,
    z.id AS zone_id,
    z.name AS zone_name,
    CASE rs_status.severity
        WHEN 1 THEN 'ERROR'
        WHEN 2 THEN 'PENDING'
        WHEN 3 THEN 'ACTIVE'
        WHEN 4 THEN 'DELETED'
        ELSE 'ACTIVE'
    END AS status
FROM recordsets rs
JOIN zones z ON z.id = rs.zone_id
LEFT JOIN (
    SELECT recordset_id,
        MIN(CASE status
            WHEN 'ERROR' THEN 1
            WHEN 'PENDING' THEN 2
            WHEN 'ACTIVE' THEN 3
            WHEN 'DELETED' THEN 4
        END) AS severity
    FROM records
    GROUP BY recordset_id
) rs_status ON rs_status.recordset_id = rs.id
WHERE z.deleted = '0';
