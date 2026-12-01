-- name: ZoneGetAllWithRecordsets :many
-- A recordset takes the worst child record status. An empty recordset is ACTIVE.
SELECT
    z.id AS zone_id,
    z.name AS zone_name,
    z.tenant_id,
    z.status AS zone_status,
    z.type AS zone_type,
    rs.id AS recordset_id,
    rs.name AS recordset_name,
    rs.type AS recordset_type,
    CASE
        WHEN MAX(r.status = 'ERROR') THEN 'ERROR'
        WHEN MAX(r.status = 'PENDING') THEN 'PENDING'
        WHEN MAX(r.status = 'ACTIVE') THEN 'ACTIVE'
        WHEN MAX(r.status = 'DELETED') THEN 'DELETED'
        ELSE 'ACTIVE'
    END AS recordset_status
FROM zones z
LEFT JOIN recordsets rs ON rs.zone_id = z.id
LEFT JOIN records r ON r.recordset_id = rs.id
WHERE z.deleted = '0'
GROUP BY z.id, z.name, z.tenant_id, z.status, z.type, rs.id, rs.name, rs.type;
