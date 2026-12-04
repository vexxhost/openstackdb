# API mapping

The initial extraction preserves the exporter's selected columns, joins,
aggregations, default deletion predicates, and index hints. Method names follow
upstream resource terminology; signatures and return projections are Go-specific.
This table is an exporter migration map, not a claim that every operation exists
with identical semantics upstream.

| Package | Former exporter query | New method |
| --- | --- | --- |
| `nova/db/main` | `GetInstances` | `InstanceGetAll` |
| `nova/db/main` | `GetServices` | `ServiceGetAll` |
| `nova/db/main` | `GetComputeNodes` | `ComputeNodeGetAll` |
| `nova/db/api` | `GetFlavors` | `FlavorGetAll` |
| `nova/db/api` | `GetQuotas` | `QuotaGetAll` |
| `nova/db/api` | `GetAggregates` | `AggregateGetAll` |
| `nova/db/api` | `GetAggregateHosts` | `AggregateHostGetAll` |
| `nova/db/api` | `GetQuotaClassDefaults` | `QuotaClassGetDefaults` |
| `nova/db/api` | `GetQuotaUsages` | `QuotaUsageGetAll` |
| `cinder/db` | `GetAllServices` | `ServiceGetAll` |
| `cinder/db` | `GetProjectQuotaLimits` | `QuotaGetProjectLimits` |
| `cinder/db` | `GetProjectQuotaUsages` | `QuotaUsageGetAll` |
| `cinder/db` | `GetAllProjectQuotas` | `QuotaGetAllWithUsage` |
| `cinder/db` | `GetVolumeTypes` | `VolumeTypeGetAll` |
| `cinder/db` | `GetSnapshotCount` | `SnapshotCount` |
| `cinder/db` | `GetAllVolumes` | `VolumeGetAllWithAttachments` |
| `glance/db` | `GetAllImages` | `ImageGetAll` |
| `designate/db` | `ListZonesAndRecordsets` (zone details) | `ZoneGetAll` |
| `designate/db` | `ListZonesAndRecordsets` (per-zone counts) | `RecordsetCountByZone` |
| `designate/db` | `ListZonesAndRecordsets` (recordset details) | `RecordsetGetAllWithStatus` |
| `heat/db` | `GetStackMetrics` | `StackGetAll` |
| `ironic/db` | `GetNodeMetrics` | `GetNodeList` |
| `keystone/db` | `GetProjectMetrics` | `ListProjects` |
| `keystone/db` | `GetDomainMetrics` | `ListDomains` |
| `keystone/db` | `GetUserMetrics` | `ListUsers` |
| `keystone/db` | `GetRegionMetrics` | `ListRegions` |
| `keystone/db` | `GetGroupMetrics` | `ListGroups` |
| `magnum/db` | `GetClusterMetrics` | `GetClusterList` |
| `manila/db` | `GetShareMetrics` | `ShareGetAllWithInstances` |
| `neutron/db` | `GetAgents` | `GetAgents` |
| `neutron/db` | `GetHARouterAgentPortBindingsWithAgents` | `GetHARouterAgentPortBindingsWithAgents` |
| `neutron/db` | `GetRouters` | `GetRouters` |
| `neutron/db` | `GetFloatingIPs` | `GetFloatingIPs` |
| `neutron/db` | `GetNetworks` | `GetNetworks` |
| `neutron/db` | `GetSubnets` | `GetSubnets` |
| `neutron/db` | `GetPorts` | `GetPorts` |
| `neutron/db` | `GetSecurityGroupCount` | `GetSecurityGroupCount` |
| `neutron/db` | `GetNetworkIPAvailabilitiesUsed` | `GetNetworkIPAvailabilitiesUsed` |
| `neutron/db` | `GetNetworkIPAvailabilitiesTotal` | `GetNetworkIPAvailabilitiesTotal` |
| `neutron/db` | `GetSubnetPools` | `GetSubnetPools` |
| `neutron/db` | `GetQuotas` | `GetQuotas` |
| `neutron/db` | `GetResourceCountsByProject` | `GetResourceCountsByProject` |
| `octavia/db/repositories` | `GetAllPools` | `PoolGetAll` |
| `octavia/db/repositories` | `GetAllLoadBalancersWithVip` | `LoadBalancerGetAllWithVIP` |
| `octavia/db/repositories` | `GetAllAmphora` | `AmphoraGetAll` |
| `octavia/db/repositories` | — | `QuotaGetAll` (`QuotaRepository.GetAll`) |
| `octavia/db/repositories` | — | `QuotaUsageGetAll` (`QuotaRepository.GetUsage`) |
| `placement/objects` | `GetResourceMetrics` | `GetResourceProviderInventories` |
| `placement/objects` | `GetAllocationsByProject` | `GetAllocationsByProject` |
| `placement/objects` | `GetConsumerCountByProject` | `GetConsumerCountByProject` |
| `placement/objects` | `GetResourceClasses` | `GetResourceClasses` |
| `placement/objects` | `GetConsumers` | `GetConsumers` |

## Upstream references

- [Nova main database API](https://github.com/openstack/nova/blob/master/nova/db/main/api.py): `instance_get_by_uuid`, `instance_get_all_by_filters`, `service_get_all`, `compute_node_get_all`.
- [Nova API database](https://github.com/openstack/nova/tree/master/nova/db/api) and [objects](https://github.com/openstack/nova/tree/master/nova/objects): flavor, aggregate, and quota data.
- [Cinder DB API](https://github.com/openstack/cinder/blob/master/cinder/db/api.py): `volume_get`, `volume_get_all`, `volume_type_get_all`, `service_get_all`, `quota_get_all_by_project`, `quota_usage_get_all_by_project`, `quota_class_get_defaults`.
- [Glance DB API](https://github.com/openstack/glance/blob/master/glance/db/sqlalchemy/api.py): `image_get`, `image_get_all`.
- [Designate storage](https://github.com/openstack/designate/blob/master/designate/storage/sqlalchemy/__init__.py): `find_zones`, `find_recordsets`, `count_recordsets`. The library also follows [Designate's UUID conversion](https://github.com/openstack/designate/blob/master/designate/storage/sqlalchemy/types.py) and [recordset status precedence](https://github.com/openstack/designate/blob/master/designate/objects/recordset.py).
- [Ironic DB API](https://github.com/openstack/ironic/blob/master/ironic/db/api.py) and [Magnum DB API](https://github.com/openstack/magnum/blob/master/magnum/db/api.py): `get_node_list`, `get_cluster_list`.
- [Heat DB API](https://github.com/openstack/heat/blob/master/heat/db/api.py): `stack_get_all`.
- [Manila DB API](https://github.com/openstack/manila/blob/master/manila/db/api.py): share operations; the instance join is an explicit extension.
- [Keystone backends](https://github.com/openstack/keystone/tree/master/keystone): `list_*` resource, identity, and catalog operations are grouped into a single read projection package here.
- [Neutron database plugins](https://github.com/openstack/neutron/tree/master/neutron/db): `get_*` resource operations; capacity/count queries are extensions.
- [Octavia repositories](https://github.com/openstack/octavia/blob/master/octavia/db/repositories.py): resource repositories with `get_all` operations.
- [Placement objects](https://github.com/openstack/placement/tree/master/placement/objects): inventory, allocation, and consumer projections.

## Deliberate differences

- Nova `ServiceGetAll` retains the exporter's requirement that `last_seen_up` and `topic` are non-null.
- The filtered APIs support exact membership and lifetime overlap, not every upstream regex, pagination, eager-loading, or authorization option.
- Current exporter queries retain their existing deleted/hidden/status predicates; they are not full upstream administrative listings.
- Errors are Go/database errors; absent single resources return `sql.ErrNoRows` rather than Python service-specific exceptions.
- Aggregate queries such as `QuotaGetAllWithUsage`, `GetResourceProviderInventories`, `GetResourceCountsByProject`, and Octavia `QuotaUsageGetAll` are explicitly library extensions. Octavia `QuotaUsageGetAll` recounts objects with `check_quota_met`'s predicate; Octavia itself enforces against the cached `in_use_*` counters that `QuotaGetAll` returns.
- Owner filtering follows each service: Neutron keeps empty-string project IDs because Neutron creates real objects with them (for example L3 HA networks and ports), while Octavia excludes them because it rejects empty project IDs.
- Designate returns canonical zone and recordset UUIDs and excludes soft-deleted zones. `RecordsetCountByZone` includes zero-count zones and can run without reading individual records. `RecordsetGetAllWithStatus` uses the child precedence `ERROR`, `PENDING`, `ACTIVE`, `DELETED` and returns `ACTIVE` for an empty recordset. Recordsets with a NULL `zone_id` have no visible zone and are omitted.
- Cinder quota queries exclude NULL and empty project IDs because Cinder quota rows belong to Keystone projects. The older Cinder exporter quota queries are unchanged.
- No cross-cell routing or historic schema negotiation is performed. Nova archive access is explicitly selected with `InstanceFilters.Archive`.

## Resource lifecycle and metadata reads

| Go operation | Upstream naming source | Scope |
| --- | --- | --- |
| `InstanceGetAllByFilters` | Nova `instance_get_all_by_filters` | Adds explicit archive and extra-metadata options; preserves timestamp fields. |
| `InstanceExtraGetByInstanceUUID` | Nova `instance_extra_get_by_instance_uuid` | Raw flavor projection, optional shadow table; absent rows return `sql.ErrNoRows`. |
| `InstanceTypeGetAll` | [Historical Nova `instance_type_get_all`](https://github.com/openstack/nova/blob/2012.1/nova/db/sqlalchemy/api.py) | Legacy type identity projection, `Inactive`, explicit `Archived` extension. |
| `VolumeTypeGetAll` | Cinder `volume_type_get_all(inactive=...)` | Optional `Inactive` includes deleted types; returns identity rows rather than a keyed Python dictionary. |
| `GetProject` | [Keystone resource backend `get_project`](https://github.com/openstack/keystone/blob/master/keystone/resource/backends/sql.py) | ID/name/enabled/domain projection; does not implement request authorization or hidden-reference policy. |

Instance and image filtered/single-resource APIs return richer record types with
lifecycle metadata. Their fixed current-resource queries remain unchanged for
exporter consumers. Deleted volume types and legacy type tables are only read
when explicitly requested. Legacy table availability is a caller/deployment
concern; errors are propagated rather than hidden.

### Cinder quota accounting

| Go operation | Upstream naming source | Scope |
| --- | --- | --- |
| `QuotaGetAllByProject` | [Cinder `quota_get_all_by_project`](https://github.com/openstack/cinder/blob/master/cinder/db/api.py) | Reads `quotas` for every project at once; raw rows instead of a per-project dictionary. |
| `QuotaUsageGetAllByProject` | [Cinder `quota_usage_get_all_by_project`](https://github.com/openstack/cinder/blob/master/cinder/db/api.py) | Reads `quota_usages` for every project at once; raw `in_use`/`reserved` rows. Usage is Cinder's cached accounting. |
| `QuotaClassGetDefaults` | [Cinder `quota_class_get_defaults`](https://github.com/openstack/cinder/blob/master/cinder/db/api.py) | Reads the `default` class from `quota_classes`; raw rows instead of a dictionary. |
| `ParseQuotaResource` | Cinder `VolumeTypeResource` key format in [`cinder/quota.py`](https://github.com/openstack/cinder/blob/master/cinder/quota.py) | Splits `<part>_<volume type name>` keys. Hand-written; re-check the global resource list on Cinder upgrades. |

Rows with a NULL or empty project ID are excluded: Cinder quota rows belong to
Keystone projects. Results are ordered by project, resource and row ID, so
callers that collapse duplicates get a stable result. Duplicate active rows,
NULL limits, zero limits and `-1` (unlimited) are returned as stored. The
existing exporter queries `QuotaGetProjectLimits`, `QuotaUsageGetAll` and
`QuotaGetAllWithUsage` keep their behavior.

Limits and usage are read separately, so usage also covers projects that have
no limit overrides. Usage is Cinder's cached accounting, not a live count of
volumes and snapshots. It can drift from the real resources until Cinder
refreshes it. `reserved` already counts open reservations.

Resource keys are either global (`volumes`, `gigabytes`, `snapshots`, `backups`,
`backup_gigabytes`, `per_volume_gigabytes`, `groups`) or per volume type, built
as `<part>_<volume type name>` where the part is `volumes`, `gigabytes` or
`snapshots`. Per-type and global accounting describe the same allocations, so
never add them together. Use `ParseQuotaResource` to split a key. Don't split
on the first underscore: that misreads `backup_gigabytes` and type names that
contain underscores. Keys hold the volume type's name, not its ID. Cinder
rewrites them when a type is renamed, but keeps them after a type is deleted,
so a parsed name may not match any type from `VolumeTypeGetAll`.

Callers resolve effective limits: a project override, then the `default` class,
then service configuration. The `quota_classes` schema is a test and
code-generation fixture, not a production migration.

### Octavia quotas

| Go operation | Upstream naming source | Scope |
| --- | --- | --- |
| `QuotaGetAll` (`QuotaRepository.GetAll`) | [Octavia `QuotasRepository`](https://github.com/openstack/octavia/blob/master/octavia/db/repositories.py) | Stored limits and cached `in_use_*` counters for every project at once; NULL and empty project IDs excluded. |
| `QuotaUsageGetAll` (`QuotaRepository.GetUsage`) | Octavia `Repositories.check_quota_met` recount predicate | Library extension: recounts all seven quota resources for every project; scans seven unindexed object tables. |

`NewQuotaRepository(db).GetAll(ctx)` / `QuotaGetAll` returns one `Quota` row per
project with the stored limits for load balancers, listeners, pools, health
monitors, members, L7 policies and L7 rules, plus Octavia's cached `in_use_*`
counters. Each value is a `sql.NullInt32`. A NULL limit means no explicit
override, and zero and -1 remain distinct values; the caller resolves configured
defaults. The `in_use_*` counters are what Octavia's `check_quota_met` and
`decrement_quota` enforce against. A NULL or zero counter means Octavia will
recount on its next quota check for that project.

`QuotaRepository.GetUsage` / `QuotaUsageGetAll` rebuilds project counts for all
seven quota resources independently, using the same predicate Octavia uses when
it recounts: the object's own `project_id` and `provisioning_status != 'DELETED'`.
Counts include ERROR and pending statuses. Each object uses its own project and
status, including children of deleted parents or parents owned by another project,
and there are no parent joins to multiply counts. Results contain only nonzero
project/resource groups, including projects without quota rows, with int64 usage.

The two reads answer different questions. `in_use_*` is what Octavia enforces
today, and `GetUsage` is what those counters should be. Compare them to detect
counter drift, which persists until Octavia reconciles it. Octavia defines no
index on `project_id` or `provisioning_status`, so `GetUsage` scans all seven
object tables. `GetAll` reads only the `quotas` table and is cheap enough for
every scrape. Run `GetUsage` as a less frequent drift check on large deployments.

Both reads exclude NULL and empty project IDs. Octavia rejects empty project IDs
(`MissingProjectID`), so such rows can never hold quota. The schema fixtures
contain only fields needed for these tests, not a complete OpenStack migration.
The MariaDB integration test is `TestOctaviaQuotas` in `tests/` and requires Docker.
