# Service Binding: ZSB_SALES_ORDER_MGMT

Service bindings are created via ADT wizard (no flat text source), so this file documents the configuration to recreate it:

| Setting            | Value                              |
|---------------------|-------------------------------------|
| Binding Name         | `ZSB_SALES_ORDER_MGMT`             |
| Binding Type         | OData V4 - UI                      |
| Service Definition   | `ZSD_SALES_ORDER_MGMT`             |
| Status               | Activate, then **Publish**         |

**Steps in ADT:**
1. Right-click package → New → Service Binding
2. Name: `ZSB_SALES_ORDER_MGMT`, Binding Type: `OData V4 - UI`
3. Reference Service Definition: `ZSD_SALES_ORDER_MGMT`
4. Activate → click **Publish**
5. Use the **Preview** button to launch the auto-generated Fiori Elements List Report / Object Page
