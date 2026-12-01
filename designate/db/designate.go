package designate

import (
	"context"

	"github.com/google/uuid"
)

type (
	ZoneGetAllRow                = zoneGetAllRow
	RecordsetCountByZoneRow      = recordsetCountByZoneRow
	RecordsetGetAllWithStatusRow = recordsetGetAllWithStatusRow
)

// ZoneGetAll returns non-deleted zones with API-format UUIDs.
func (q *Queries) ZoneGetAll(ctx context.Context) ([]ZoneGetAllRow, error) {
	rows, err := q.zoneGetAll(ctx)
	for i := range rows {
		rows[i].ID = formatUUID(rows[i].ID)
	}
	return rows, err
}

// RecordsetCountByZone returns counts for non-deleted zones, including empty zones.
func (q *Queries) RecordsetCountByZone(ctx context.Context) ([]RecordsetCountByZoneRow, error) {
	rows, err := q.recordsetCountByZone(ctx)
	for i := range rows {
		rows[i].ZoneID = formatUUID(rows[i].ZoneID)
	}
	return rows, err
}

// RecordsetGetAllWithStatus returns recordsets in non-deleted zones.
// Status follows Designate's child record precedence and defaults to ACTIVE.
func (q *Queries) RecordsetGetAllWithStatus(ctx context.Context) ([]RecordsetGetAllWithStatusRow, error) {
	rows, err := q.recordsetGetAllWithStatus(ctx)
	for i := range rows {
		rows[i].ID = formatUUID(rows[i].ID)
		rows[i].ZoneID = formatUUID(rows[i].ZoneID)
	}
	return rows, err
}

// Designate stores compact UUIDs and returns canonical UUIDs through its API.
func formatUUID(value string) string {
	id, err := uuid.Parse(value)
	if err != nil {
		return value
	}
	return id.String()
}
