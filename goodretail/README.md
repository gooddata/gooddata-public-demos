# GoodRetail demo

A retail and loyalty demo: stores, products, suppliers, promotions, loyalty members, campaigns, inventory and
workforce. The `goodretail_demo` parent workspace has 7 dashboards, 172 visualizations and 199 metrics on a star schema of
10 dimensions, 4 bridge tables and 11 fact tables. Three child workspaces inherit it, and the workspace data filter
`wdf_store_id` limits each child to its own stores through the `STORE_ID` column (`HOME_STORE_ID` in
`FCT_EMPLOYEE_SNAPSHOT`).

| Path | Content |
|---|---|
| [`dataSource/dataSource.json`](./dataSource/dataSource.json) | Snowflake data source `gdc_ds_retail_demo` in the public demo database, schema `GOODRETAIL` |
| [`dataSource/pdm.json`](./dataSource/pdm.json) | Physical data model of the 25 tables that the LDM reads |
| [`databases/ddl/snowflake.ddl`](./databases/ddl/snowflake.ddl) | Reference DDL of the 25 `GOODRETAIL` tables |
| [`workspaces/goodretail_demo`](./workspaces/goodretail_demo) | Parent workspace: logical data model, analytics and the `wdf_store_id` workspace data filter |
| [`workspaces/goodretail_distribution_centers`](./workspaces/goodretail_distribution_centers) | Child workspace: the 3 distribution centers |
| [`workspaces/goodretail_physical_stores`](./workspaces/goodretail_physical_stores) | Child workspace: the 48 physical stores |
| [`workspaces/goodretail_virtual`](./workspaces/goodretail_virtual) | Child workspace: the app, marketplace and online channels |

## The data

There are no CSV files for this demo. The data lives only in the public GoodData Snowflake database
`GOODDATA_DEMO_DATABASE`, schema `GOODRETAIL`: 24 months of history up to yesterday.

A generator inside Snowflake adds one business day every night, so date filters such as "last month" always find
data. The generator is not part of this repository.

The DDL in [`databases/ddl`](./databases/ddl) is for reference only. It shows the tables in the schema. Do not run
it against the public database: it replaces the tables and leaves them empty.

## Manual provision

1. Copy [`http-client.private.env.json.template`](./http-client.private.env.json.template) to
   `http-client.private.env.json`.
2. Fill in your GoodData Cloud or GoodData CN host name and your API token in `http-client.private.env.json`.
3. Fill in the private key in [`dataSource/dataSource.json`](./dataSource/dataSource.json), or point it at your own
   database.
4. Open [upload.http](./upload.http) in any IntelliJ IDE, or in VS Code with the `httpYac` extension.
5. In the environment drop-down, select `dev`.
6. Run every request.

Do not commit `http-client.private.env.json` or your database credentials to Git.

The LDM refers to the data source id `gdc_ds_retail_demo` and to the `GOODRETAIL` schema. If you use another data
source id or schema, change `dataSourceTableId` in [`ldm.json`](./workspaces/goodretail_demo/ldm.json).

## Source

The JSON files are generated from the GoodRetail blueprint, which stores the same workspace as GoodData Python SDK
declarative YAML. `pdm.json` is derived from the LDM, because GoodData Cloud no longer serves the physical model.
Do not edit the JSON by hand. Change the blueprint, and generate the files again:

```
python3 scripts/layouts-to-json.py <blueprint>/gooddata_layouts/<org id>/workspaces/goodretail_demo goodretail goodretail_demo \
  --wdf wdf_store_id:STORE_ID:FCT_EMPLOYEE_SNAPSHOT=HOME_STORE_ID
```

The script needs PyYAML. It removes `createdAt`, `createdBy`, `modifiedAt` and `modifiedBy`. The blueprint does not
hold the workspace data filter, so `--wdf` adds it to the LDM. The child workspaces and their filter values are not
generated: change them by hand.
