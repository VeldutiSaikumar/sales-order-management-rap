# Setup Guide — Build Order

Import objects into ADT (Eclipse) in this exact order, activating each before moving to the next.

1. **Number range object** `ZSO_NR` (SNRO) — used for Sales Order number assignment
2. **Database tables** — `db/zsalesorderh.ddl.txt`, `db/zsalesorderi.ddl.txt`
3. **CDS interface views** — `cds/interface/ZI_SalesOrder.ddls.txt`, `cds/interface/ZI_SalesOrderItem.ddls.txt`
4. **Behavior definition (interface layer)** — `behavior/ZI_SalesOrder.bdef.txt`
5. **Behavior implementation class** — `behavior-implementation/zbp_i_salesorder.clas.abap`
6. **CDS projection views** — `cds/projection/ZC_SalesOrder.ddls.txt`, `cds/projection/ZC_SalesOrderItem.ddls.txt`
7. **Behavior definition (projection layer)** — `behavior/ZC_SalesOrder.bdef.txt`
8. **Metadata extensions (Fiori annotations)** — `annotations/ZC_SalesOrder.metadataext.txt`, `annotations/ZC_SalesOrderItem.metadataext.txt`
9. **Service definition** — `service/ZSD_SALES_ORDER_MGMT.srvd.txt`
10. **Service binding** — see `service/ZSB_SALES_ORDER_MGMT.srvb.md`, activate, then **Publish**
11. **Preview** the service binding to launch the Fiori Elements List Report / Object Page

## Notes on the "unmanaged" design choice

True unmanaged RAP is being phased out for new ABAP Cloud development. This project uses **managed RAP with custom save logic** (validations + determinations triggered `on save`), which achieves the same outcome — custom number-range assignment and derived field calculation at save time — using the currently supported, cloud-ready pattern.
