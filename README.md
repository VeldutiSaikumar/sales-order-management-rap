# Sales Order Management — SAP RAP / OData V4 / Fiori Elements

A full-stack SAP backend application built with the **RESTful ABAP Programming Model (RAP)**, exposing a Sales Order **Header–Item** data model through **OData V4** and consumed by an auto-generated **SAP Fiori Elements** UI (List Report + Object Page).

## ✨ Features

- Header–Item composition (`Sales Order` → `Items`) using CDS view entities
- Custom save logic: automatic order-number assignment via number range, and net-amount recalculation on save
- Field-level validation (`validateCustomer`) and derivation (`calculateNetAmount`) using RAP determinations/validations
- Fiori Elements List Report and Object Page, driven entirely by CDS annotations — no custom UI5 code required
- Draft-ready projection layer, instance-based authorization checks

## 🏗️ Architecture

```
┌─────────────────────────────┐
│   SAP Fiori Elements UI     │   List Report + Object Page
│   (auto-generated)          │
└──────────────┬──────────────┘
               │ OData V4
┌──────────────▼──────────────┐
│  Service Binding             │  ZSB_SALES_ORDER_MGMT
│  Service Definition           │  ZSD_SALES_ORDER_MGMT
└──────────────┬──────────────┘
               │
┌──────────────▼──────────────┐
│  CDS Projection Views        │  ZC_SalesOrder / ZC_SalesOrderItem
│  + Metadata Extensions        │  (Fiori annotations)
│  + Projection Behavior Defs   │
└──────────────┬──────────────┘
               │
┌──────────────▼──────────────┐
│  CDS Interface Views          │  ZI_SalesOrder / ZI_SalesOrderItem
│  + Behavior Definitions       │  (managed + custom save logic)
│  + Behavior Implementation    │  zbp_i_salesorder
└──────────────┬──────────────┘
               │
┌──────────────▼──────────────┐
│  Database Tables              │  ZSALESORDERH / ZSALESORDERI
└──────────────────────────────┘
```

## 📁 Repository Structure

```
sales-order-management-rap/
├── db/                        # Persistence layer (DDL source)
│   ├── zsalesorderh.ddl.txt
│   └── zsalesorderi.ddl.txt
├── cds/
│   ├── interface/             # Basic/interface CDS views
│   │   ├── ZI_SalesOrder.ddls.txt
│   │   └── ZI_SalesOrderItem.ddls.txt
│   └── projection/            # Consumption CDS views
│       ├── ZC_SalesOrder.ddls.txt
│       └── ZC_SalesOrderItem.ddls.txt
├── behavior/                  # Behavior definitions (.bdef)
│   ├── ZI_SalesOrder.bdef.txt
│   └── ZC_SalesOrder.bdef.txt
├── behavior-implementation/   # ABAP behavior handler class
│   └── zbp_i_salesorder.clas.abap
├── service/                   # Service definition & binding config
│   ├── ZSD_SALES_ORDER_MGMT.srvd.txt
│   └── ZSB_SALES_ORDER_MGMT.srvb.md
├── annotations/                # Fiori Elements metadata extensions
│   ├── ZC_SalesOrder.metadataext.txt
│   └── ZC_SalesOrderItem.metadataext.txt
├── docs/
│   └── setup-guide.md         # Step-by-step ADT build order
├── LICENSE
└── README.md
```

> **Note:** Files use `.txt`/`.abap` extensions for readability on GitHub, since SAP CDS/behavior source doesn't have a standard file extension outside of ADT. Rename to `.ddl`, `.bdef`, etc. if importing into abapGit.

## 🚀 Getting Started

1. Clone this repository
2. Follow [`docs/setup-guide.md`](docs/setup-guide.md) for the exact ADT build order
3. Copy each object's source into a new ABAP Cloud project in Eclipse/ADT
4. Activate all objects top-down: tables → CDS interface → behavior def → behavior impl → CDS projection → projection behavior → service definition → service binding
5. Publish the service binding and preview the Fiori Elements app

## 🛠️ Tech Stack

- **SAP BTP ABAP Environment** (ABAP Cloud)
- RAP (RESTful ABAP Programming Model) — managed implementation with custom save logic
- CDS View Entities, Behavior Definitions
- OData V4
- SAP Fiori Elements (List Report / Object Page)

## 📄 License

MIT — see [LICENSE](LICENSE).

## 👤 Author

**Saikumar Velduti**
[LinkedIn](https://www.linkedin.com/in/surya-saikumar-velduti-49487b296/) · [GitHub](https://github.com/VeldutiSaikumar)
