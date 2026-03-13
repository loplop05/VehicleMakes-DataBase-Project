# 🚗 Vehicle Database SQL Queries

A collection of SQL queries and views built on the **VehicleMakesDB** database — a relational dataset containing detailed vehicle information including makes, models, submodels, body types, drive types, fuel types, and engine specs.

---

## 📦 Database Schema

The database consists of the following tables:

| Table | Description |
|-------|-------------|
| **VehicleDetails** | Core vehicle records (year, engine, doors, etc.) |
| **Makes** | Vehicle manufacturer names |
| **MakeModels** | Models per manufacturer |
| **SubModels** | Submodel variants per model |
| **Bodies** | Body style types (e.g. Sport Utility, Sedan) |
| **DriveTypes** | Drive configurations (e.g. FWD, RWD, AWD) |
| **FuelTypes** | Fuel categories (e.g. GAS, Diesel, Electric) |

---

## 🗂️ Views Created

| View | Description |
|------|-------------|
| **VehicleMasterDetails** | Master join view combining all tables into a single readable record per vehicle |
| **NumberOfVehiclesPerMake** | Aggregated vehicle count per make (1950–2000) with the grand total included |

---

## 🔍 Query Reference

| # | Topic |
|---|-------|
| 1 | Get all vehicles manufactured between 1950 and 2000 |
| 2 | Count vehicles manufactured between 1950 and 2000 |
| 3 | Vehicle count per make (1950–2000), sorted highest to lowest |
| 4 | Filter aggregated results using `HAVING` vs subquery approach |
| 5 | Per-make vehicle counts for years 1950–2000 |
| 6 | Per-make counts alongside the overall grand total |
| 7 | Percentage share of each make out of all vehicles |
| 8 | Vehicle breakdown by Make + Fuel Type combination |
| 9 | Get all vehicles that run on GAS |
| 10 | Get distinct makes that manufacture at least one GAS vehicle |
| 11 | Count how many makes manufacture GAS vehicles |
| 12 | Rank all makes by total vehicle count, highest to lowest |
| 13 | Get makes with more than 20,000 total vehicles |
| 14 | Get makes whose name starts with the letter 'B' |
| 15 | Get makes whose name ends with the letter 'W' |
| 16 | Get distinct makes that manufacture FWD vehicles |
| 17 | Count how many makes manufacture FWD vehicles |
| 18 | Vehicle count per make per drive type, ordered by make then count |
| 19 | Same as #18 but limited to combinations with more than 10,000 vehicles |
| 20 | Get all vehicles with no door information recorded (NULL) |
| 21 | Count vehicles with NULL door values |
| 22 | Calculate the percentage of vehicles missing door information |
| 23 | Find distinct makes that offer the 'Elite' submodel |
| 24 | Get vehicles with an OHV engine and exactly 4 cylinders |
| 25 | Get Sport Utility vehicles manufactured after 2020 |
| 26 | Check if any vehicle from the year 1950 exists using `EXISTS` |
| 27 | Display door count as descriptive words; NULL shown as 'Not Set' |
| 28 | Calculate each vehicle's age based on the current year |
| 29 | Get vehicles with an age between 15 and 25 years |
| 30 | Get minimum, maximum, and average engine displacement (CC) |
| 31 | Find the vehicle(s) with the smallest engine (lowest CC) |
| 32 | Find the vehicle(s) with the largest engine (highest CC) |
| 33 | Get all vehicles with engine CC below the average |
| 34 | Get all vehicles with engine CC above the average |
| 35 | Count how many vehicles have above-average engine CC |
| 36 | List all distinct engine CC values, highest to lowest |
| 37 | Get the top 3 largest distinct engine CC values |
| 38 | Get all vehicles whose CC matches one of the top 3 values |
| 39 | Get make and vehicle name for top 3 engine CC vehicles |
| 40 | List all distinct engine CC values with the overall min/max range |
| 41 | Assign a tax bracket to each engine CC value using `CASE` ranges |
| 42 | Get the total door count for all Ford vehicles |
| 43 | Count how many distinct models each make offers |
| 44 | Get the top 3 makes with the most models |
| 45 | Find the highest model count any single make has |

---

## 💡 SQL Concepts Demonstrated

- `INNER JOIN` across multiple related tables
- Aggregate functions: `COUNT`, `SUM`, `MIN`, `MAX`, `AVG`
- `GROUP BY` with `HAVING` vs subquery-based filtering
- Correlated subqueries and scalar subqueries
- `CASE` expressions for conditional labels and tax bracket assignment
- `LIKE` for pattern matching on string columns
- `EXISTS` for efficient existence checks
- `CAST` to `FLOAT` to prevent integer division truncation
- `NULL` detection and percentage calculation
- `DISTINCT` combined with `TOP N`
- `NEWID()` for random row ordering
- Creating and querying reusable **Views**
- The `N''` Unicode prefix for multilingual string compatibility

---

## 🛠️ Requirements

- Microsoft SQL Server (T-SQL syntax)
- The `VehicleMakesDB` database with all referenced tables populated

---

## 📁 File Structure
```
📄 queries.sql    — All queries with inline comments
📄 README.md      — Project documentation
```

---

