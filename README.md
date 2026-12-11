# MySQL_Chapter10_11

## Table of Contents

- [Tech Stack](#tech-stack)
- [Installation](#installation)
- [Whole Diagram](#whole-diagram)
- [Each Table](#each-table)
- [Validation](#validation)
- [Help](#help)
- [Author](#author)

## Tech Stack

![GitHub](https://img.shields.io/badge/GitHub-000000.svg?style=for-the-badge&logo=GitHub)
![SQL](https://img.shields.io/badge/SQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)

**Database:** MySQL sales database designed in MySQL Workbench

[Back to the top](#table-of-contents)

## Installation

1. Clone the `MySQL_Chapter10_11` repository to your computer.
2. Install MySQL Server and MySQL Workbench if they are not already installed.
3. Open the `.mwb` model in MySQL Workbench to review the EER diagram, or open the exported `.sql` file to inspect the schema script.
4. In MySQL Workbench, use **Database → Forward Engineer** to create the database from the model, or run the provided SQL export against your MySQL server.
5. Refresh the Schemas panel and select the created database before running any follow-up queries.
6. Save the EER diagram images and a screenshot showing successful forward engineering in the `assets` folder.

[Back to the top](#table-of-contents)

## Whole Diagram

### What This Exercise Was About

This assignment extends the Chapter 8 sales database into a relational design. The EER model organizes product catalog information, stores and employees, customers, and sales transactions so that related records connect through primary and foreign keys. The model is saved as a Workbench `.mwb` file and exported as a `.sql` script that can be forward engineered into a database.

### New Concepts

- EER diagrams and Crow’s Foot relationship notation
- Primary keys with auto-generated values and foreign-key relationships
- Choosing data types, nullability, defaults, and unique constraints
- Audit fields for the user who last changed a record and the change timestamp
- Indexes for foreign keys and commonly filtered fields such as transaction date
- Referential actions: `ON UPDATE CASCADE` and `ON DELETE RESTRICT`
- Forward engineering a model into a database

### Learning Outcomes

The finished model should represent the sales data as related tables, enforce the stated key and integrity rules, and be clear enough to review and forward engineer. Its layout should make the tables, indexes, and relationships readable with minimal line overlap.

**Screenshots of Tables:**

<img src="assets/Ch10-11_ERR_SS.png" alt="Whole Table" width="500">


[Back to the top](#table-of-contents)

---

## Each Table

### What This Exercise Was About

The model contains lookup tables for product attributes and geography, tables for products and people, and transaction header and detail tables. The tables below follow the assignment diagrams; confirm their final names and columns against the submitted `.mwb` and `.sql` files.

| Table | Role in the model |
| --- | --- |
| `country` | Lookup for country names referenced by customers, stores, employees, and sizes. |
| `store` | Store identity and location details. |
| `employee` | Store employees, including role-related transaction references and employment dates. |
| `customer` | Customer contact and location details. |
| `category` | Product category lookup. |
| `gender` | Gender lookup used by items. |
| `color` | Color lookup used by items. |
| `size` | Size lookup, associated with a country. |
| `item` | Product catalog record, including code, description, category, gender, color, size, and price. |
| `transaction` | Sales transaction header, connecting a store, customer, and employee roles to a date/time and register. |
| `transaction_item` | Transaction detail rows connecting each transaction to its items, quantities, prices, and discounts. |

The diagrams show primary identifiers and audit fields across the tables. They also show unique descriptions for lookup values, a unique store name, a unique item code, and indexes supporting foreign-key lookups and transaction-date filtering. Some relationships are optional; examples in the assignment include `color_id`, `salesperson_id`, and `cashier_id`.

### New Concepts

- Separating transaction headers from transaction line items
- Using lookup tables to keep repeated categories and attributes consistent
- Modeling optional foreign keys where a related value may be absent
- Applying unique indexes to values that should not repeat
- Indexing foreign-key and date columns

### Learning Outcomes

Each table should have an auto-generated primary key, suitable column types and constraints, and audit fields recording who last changed the record and when. Child records should reference their parent or lookup records. Foreign keys should use `ON UPDATE CASCADE` and `ON DELETE RESTRICT` as specified by the assignment.

**Screenshot of Output:**

<img src="assets/Ch10-11_CountryTable.png" alt="Country Table" width="500">

<img src="assets/Ch10-11_StoreTable.png" alt="Store Table" width="500">

<img src="assets/Ch10-11_EmployeeTable.png" alt="Employee Table" width="500">

<img src="assets/Ch10-11_CustomerTable.png" alt="Customer Table" width="500">

<img src="assets/Ch10-11_CategoryTable.png" alt="Category Table" width="500">

<img src="assets/Ch10-11_GenderTable.png" alt="Gender Table" width="500">

<img src="assets/Ch10-11_ColorTable.png" alt="Color Table" width="500">

<img src="assets/Ch10-11_SizeTable.png" alt="Size Table" width="500">

<img src="assets/Ch10-11_ItemTable.png" alt="Item Table" width="500">

<img src="assets/Ch10-11_TransactionTable.png" alt="Transaction Table" width="500">

<img src="assets/Ch10-11_TransactionItemTable.png" alt="Transaction Item Table" width="500">


[Back to the top](#table-of-contents)

---

## Validation

### What This Exercise Was About

Validation confirms that the schema can be created from the EER model and that its relationships and constraints match the assignment requirements.

### New Concepts

- Checking a model through forward engineering
- Verifying primary keys, foreign keys, indexes, nullability, and uniqueness in the created schema
- Confirming referential actions and audit columns in the generated SQL and database

### Learning Outcomes

Before submission, verify that:

1. Every table has an auto-generated primary key and the required audit fields.
2. Columns use appropriate data types, defaults, nullability, and uniqueness rules.
3. Child tables have foreign keys to their parent or lookup tables, with `ON UPDATE CASCADE` and `ON DELETE RESTRICT`.
4. Filtering columns such as the transaction date and foreign-key columns have appropriate indexes.
5. The Workbench model forward engineers successfully and creates the expected tables and indexes.
6. The `.mwb` model, `.sql` export, diagram images, forward-engineering evidence, and a Markdown peer or self-review are included in the repository.

**Screenshot of Output:**

<img src="assets/Ch10-11_ForwardEngineerValidation.png" alt="Proof of Forward Engineer" width="500">

[Back to the top](#table-of-contents)

---

## Help

If you encounter issues while completing the exercises, try the following troubleshooting steps:

- Make sure the MySQL server is running and Workbench is connected to it.
- Confirm the intended schema is selected before running SQL statements.
- Check that the model and SQL export use the same table and column names.
- Execute SQL statements individually to locate errors.
- Verify that referenced parent or lookup tables exist before creating foreign keys.
- Check nullable relationships, such as `color_id`, `salesperson_id`, or `cashier_id`, when records may not have an associated value.
- Confirm primary keys, unique constraints, indexes, audit fields, and foreign-key actions in the generated schema.
- Refresh the Schemas panel after creating or changing tables.
- Keep the `.mwb` model, `.sql` export, required images in `assets/`, and the Markdown peer/self-review in the repository.

Helpful references:

- [MySQL Workbench forward engineering tutorial](https://youtu.be/eVGEea7adDM?si=cz1Fbqxr9VgioIEh)
- [MariaDB data types reference](https://mariadb.com/kb/en/data-types/)
- [Database normalization guide](https://guides.visual-paradigm.com/a-comprehensive-guide-to-database-normalization-with-examples/)
- [Crow’s Foot notation reference](https://www.vivekmchawla.com/erd-crows-foot-relationship-symbols-cheat-sheet/)

[Back to the top](#table-of-contents)

## Author

<img src="https://github.com/Clay-Rasmussen.png" alt="Profile Picture" width="100" />

**Clay Rasmussen**

- **GitHub profile:** [Clay-Rasmussen](https://github.com/Clay-Rasmussen)
- **Email:** [clrasm02@wsc.edu](mailto:clrasm02@wsc.edu)

[Back to the top](#table-of-contents)
