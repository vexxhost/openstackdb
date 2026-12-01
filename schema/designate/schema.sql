CREATE TABLE zones (
    id CHAR(32) NOT NULL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    tenant_id VARCHAR(36),
    status VARCHAR(16) NOT NULL,
    type VARCHAR(16) NOT NULL,
    deleted CHAR(32) NOT NULL DEFAULT '0'
);

CREATE TABLE recordsets (
    id CHAR(32) NOT NULL PRIMARY KEY,
    zone_id CHAR(32) NOT NULL,
    name VARCHAR(255) NOT NULL,
    type VARCHAR(16) NOT NULL,
    CONSTRAINT recordsets_zone_fk FOREIGN KEY (zone_id) REFERENCES zones(id) ON DELETE CASCADE
);

CREATE TABLE records (
    id CHAR(32) NOT NULL PRIMARY KEY,
    recordset_id CHAR(32) NOT NULL,
    status VARCHAR(16) NOT NULL,
    FOREIGN KEY (recordset_id) REFERENCES recordsets(id) ON DELETE CASCADE
);
