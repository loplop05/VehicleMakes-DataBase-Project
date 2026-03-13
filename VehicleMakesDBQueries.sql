use VehicleMakesDB

-- Basic table exploration queries
select * from VehicleDetails
select * from Makes
select * from MakeModels
select * from SubModels
select * from Bodies
select * from DriveTypes
select * from FuelTypes


-- Creates a master view that joins all related tables together
-- providing a complete, human-readable vehicle record in one place
create view VehicleMasterDetails as 
SELECT VehicleDetails.ID, VehicleDetails.MakeID, Makes.Make, VehicleDetails.ModelID, MakeModels.ModelName, VehicleDetails.SubModelID, SubModels.SubModelName, VehicleDetails.BodyID, Bodies.BodyName, 
                  VehicleDetails.Vehicle_Display_Name, VehicleDetails.Year, VehicleDetails.DriveTypeID, DriveTypes.DriveTypeName, VehicleDetails.Engine, VehicleDetails.Engine_CC, VehicleDetails.Engine_Cylinders, VehicleDetails.Engine_Liter_Display, 
                  VehicleDetails.FuelTypeID, FuelTypes.FuelTypeName, VehicleDetails.NumDoors
FROM     FuelTypes INNER JOIN
                  Bodies INNER JOIN
                  Makes INNER JOIN
                  MakeModels ON Makes.MakeID = MakeModels.MakeID INNER JOIN
                  SubModels ON MakeModels.ModelID = SubModels.ModelID INNER JOIN
                  VehicleDetails ON Makes.MakeID = VehicleDetails.MakeID AND MakeModels.ModelID = VehicleDetails.ModelID AND SubModels.SubModelID = VehicleDetails.SubModelID ON Bodies.BodyID = VehicleDetails.BodyID INNER JOIN
                  DriveTypes ON VehicleDetails.DriveTypeID = DriveTypes.DriveTypeID ON FuelTypes.FuelTypeID = VehicleDetails.FuelTypeID

-- View all master vehicle details
select * from VehicleMasterDetails


--1: Get all vehicles manufactured between 1950 and 2000
select * from VehicleMasterDetails
where year between 1950 and 2000

--2: Count how many vehicles were manufactured between 1950 and 2000
select count(*) as NumberOfVehicles from VehicleMasterDetails
where year between 1950 and 2000


--3: Count vehicles per make for years 1950–2000, ordered from most to least
select Makes.Make , count(*) as NumberOfVehicles
from VehicleDetails inner join 
makes on VehicleDetails.MakeID = Makes.MakeID
where (VehicleDetails.year between 1950 and 2000)
group by Make
order by  NumberOfVehicles desc


--4: Get makes that had more than 12,000 vehicles between 1950 and 2000
-- Version A: Using HAVING (cleaner, preferred approach)
select Makes.Make ,count(*) as NumberOfVehicles
from VehicleDetails inner join 
Makes on VehicleDetails.MakeID = Makes.MakeID
where (VehicleDetails.Year between 1950 and 2000)
group by Makes.Make
having count(*) > 12000

-- Version B: Using a subquery instead of HAVING (same result, less efficient)
select * from 
(
    select Makes.Make ,count(*) as NumberOfVehicles
    from VehicleDetails inner join 
    Makes on VehicleDetails.MakeID = Makes.MakeID
    where (VehicleDetails.Year between 1950 and 2000)
    group by Makes.Make
) R1 
where NumberOfVehicles > 12000
order by NumberOfVehicles desc


--5: Count vehicles per make for years 1950–2000 (without any filter on count)
select Makes.Make ,count(*) as NumberOfVehicles
from VehicleDetails inner join 
Makes on VehicleDetails.MakeID = Makes.MakeID
where (VehicleDetails.Year between 1950 and 2000)
group by Makes.Make


--6: Count vehicles per make (1950–2000) alongside the total count of ALL vehicles
-- Uses a correlated subquery to include the grand total in every row
select Makes.Make , count(*) as NumberOfVehicles,
    (select count(*) as TotalVehicles from VehicleDetails) as TotalVehicles
from VehicleDetails inner join 
Makes on VehicleDetails.MakeID = Makes.MakeID
where (VehicleDetails.Year between 1950 and 2000)
group by Makes.Make
order by NumberOfVehicles desc


-- Creates a view storing vehicle count per make (1950–2000) with the grand total included
create view NumberOfVehiclesPerMake as
select Makes.Make , count(*) as NumberOfVehicles,
(select count(*) as TotalVehicles from VehicleDetails) as TotalVehicles
from VehicleDetails inner join 
Makes on VehicleDetails.MakeID = Makes.MakeID
where (VehicleDetails.Year between 1950 and 2000)
group by Makes.Make


-- 7: Calculate each make's percentage share of all vehicles
-- Uses CAST to float to avoid integer division truncation
select *, cast(NumberOfVehicles as float) / cast(TotalVehicles as float) as perc 
from (select * from NumberOfVehiclesPerMake) R1
order by NumberOfVehicles desc


-- 8: Get vehicle count broken down by both Make and Fuel Type for years 1950–2000
select Makes.Make, FuelTypes.FuelTypeName, count(*) as NumberOfVehicles
from VehicleDetails 
inner join 
FuelTypes on VehicleDetails.FuelTypeID = FuelTypes.FuelTypeID
inner join
Makes on VehicleDetails.MakeID = Makes.MakeID
where (VehicleDetails.Year between 1950 and 2000)
group by FuelTypes.FuelTypeName, Makes.Make
order by Makes.Make

-- 9: Get all vehicle records that run on GAS
-- N prefix is used for Unicode support (e.g., Arabic text compatibility)
select * from VehicleDetails
inner join 
FuelTypes on VehicleDetails.FuelTypeID = FuelTypes.FuelTypeID
where FuelTypes.FuelTypeName = N'GAS'
order by MakeID;

-- 10: Get distinct list of Makes that have at least one GAS-fueled vehicle
select distinct Makes.Make, FuelTypes.FuelTypeName
from VehicleDetails
inner join 
FuelTypes on VehicleDetails.FuelTypeID = FuelTypes.FuelTypeID
inner join 
Makes on VehicleDetails.MakeID = Makes.MakeID
where (FuelTypes.FuelTypeName = N'GAS')


-- 11: Count how many unique Makes manufacture at least one GAS vehicle
select count(*) as TotalMakesRunOnGas 
from (
    select distinct (Makes.Make), FuelTypes.FuelTypeName
    from VehicleDetails
    inner join 
    FuelTypes on VehicleDetails.FuelTypeID = FuelTypes.FuelTypeID
    inner join 
    Makes on VehicleDetails.MakeID = Makes.MakeID
    where (FuelTypes.FuelTypeName = N'GAS')
) r1


-- 12: Count total vehicles per make across all years, ordered from highest to lowest
select Makes.Make , count(*) as NumberOfVehicles
from VehicleDetails
inner join
Makes on VehicleDetails.MakeID = Makes.MakeID 
group by Make
order by NumberOfVehicles desc


-- Preview: Peek at the first 3 rows of VehicleDetails
select top 3 * from VehicleDetails

-- 13: Get makes that have manufactured more than 20,000 vehicles in total
select Makes.Make , count(*) as VehiclesCount
from VehicleDetails 
inner join 
Makes on VehicleDetails.MakeID = Makes.MakeID
group by Makes.Make
having count(*) > 20000
order by VehiclesCount desc


-- 14: Get all makes whose name starts with the letter 'B'
select Makes.Make from Makes
where Makes.Make like 'B%'

-- 15: Get all makes whose name ends with the letter 'W'
select Makes.Make from Makes
where Makes.Make like '%w'

-- 16: Get distinct makes that manufacture FWD (Front-Wheel Drive) vehicles
select distinct Makes.Make, DriveTypes.DriveTypeName
from VehicleDetails
inner join 
Makes on VehicleDetails.MakeID = Makes.MakeID
inner join 
DriveTypes on VehicleDetails.DriveTypeID = DriveTypes.DriveTypeID
where DriveTypeName = N'FWD'


-- 17: Count how many distinct makes manufacture FWD vehicles
select count(*) as Total from (
    select distinct Makes.Make, DriveTypes.DriveTypeName
    from VehicleDetails
    inner join 
    Makes on VehicleDetails.MakeID = Makes.MakeID
    inner join 
    DriveTypes on VehicleDetails.DriveTypeID = DriveTypes.DriveTypeID
    where DriveTypeName = N'FWD'
) R1


-- 18: Count vehicles per Make per DriveType, ordered by make A–Z then count high–low
select Makes.Make, DriveTypes.DriveTypeName, count(*) as total
from VehicleDetails 
inner join 
Makes on VehicleDetails.MakeID = Makes.MakeID
inner join 
DriveTypes on VehicleDetails.DriveTypeID = DriveTypes.DriveTypeID
group by DriveTypes.DriveTypeName, Makes.Make
order by make asc, total desc

-- 19: Same as above but only includes Make/DriveType combos with more than 10,000 vehicles
select Makes.Make, DriveTypes.DriveTypeName, count(*) as total
from VehicleDetails 
inner join 
Makes on VehicleDetails.MakeID = Makes.MakeID
inner join 
DriveTypes on VehicleDetails.DriveTypeID = DriveTypes.DriveTypeID
group by DriveTypes.DriveTypeName, Makes.Make
having count(*) > 10000
order by make asc, total desc


-- 20: Get all vehicles where NumDoors is NULL (door info not recorded)
select * from VehicleDetails
where NumDoors is null

-- 21: Count how many vehicles have no door information recorded
select count(*) as TotalVehiclesWithoutDoors from VehicleDetails
where NumDoors is null

-- 22: Calculate the percentage of vehicles that have no door information
-- Uses subqueries and CAST to float to avoid integer division
select (
    cast((select count(*) as TotalVehiclesWithoutDoors from VehicleDetails where NumDoors is null) as float)
    / cast((select count(*) from VehicleDetails as total) as float)
) as Perc


-- 23: Get distinct makes that have a SubModel named 'Elite'
select distinct makes.MakeID, makes.Make, SubModels.SubModelName
from VehicleDetails 
inner join 
Makes on VehicleDetails.MakeID = Makes.MakeID
inner join 
SubModels on VehicleDetails.SubModelID = SubModels.SubModelID
where SubModels.SubModelName = 'Elite'


-- 24: Get all vehicles with an OHV engine AND exactly 4 cylinders
select Makes.Make, VehicleDetails.*
from VehicleDetails 
inner join 
Makes on VehicleDetails.MakeID = Makes.MakeID
where (VehicleDetails.Engine like '%OHV%') and (VehicleDetails.Engine_Cylinders = 4)


-- 25: Get all Sport Utility vehicles manufactured after the year 2020
select Bodies.BodyName, VehicleDetails.*
from VehicleDetails 
inner join 
Makes on VehicleDetails.MakeID = Makes.MakeID
inner join 
Bodies on VehicleDetails.BodyID = Bodies.BodyID
where (BodyName = 'Sport Utility') and (VehicleDetails.Year > 2020)


-- 26: Check if any vehicle from the year 1950 exists in the database
-- Returns 1 if found, nothing if not (uses EXISTS for efficiency)
select r = 1 from VehicleDetails
where exists ( 
    select top 1 * from VehicleDetails
    where VehicleDetails.year = 1950
)


-- 27: Display number of doors as words; shows 'Not Set' for NULL values
-- Uses a CASE expression to map numeric door counts to readable labels
select VehicleDetails.Vehicle_Display_Name, VehicleDetails.NumDoors,
case
    when VehicleDetails.NumDoors = 0 then 'Zero Doors'
    when VehicleDetails.NumDoors = 1 then 'One Door'
    when VehicleDetails.NumDoors = 2 then 'Two Doors'
    when VehicleDetails.NumDoors = 3 then 'Three Doors'
    when VehicleDetails.NumDoors = 4 then 'Four Doors'
    when VehicleDetails.NumDoors = 5 then 'Five Doors'
    when VehicleDetails.NumDoors = 6 then 'Six Doors'
    when VehicleDetails.NumDoors = 8 then 'Four Doors'
    else 'Not Set'
end as NumDoorsDescription
from VehicleDetails


-- 28: Calculate the age of each vehicle based on the current year
select VehicleDetails.Vehicle_Display_Name, VehicleDetails.Year,
    (YEAR(GETDATE()) - VehicleDetails.Year) as age
from VehicleDetails
order by age desc


-- 29: Get vehicles with an age between 15 and 25 years
-- Uses a subquery to calculate age first, then filters on it
select * from
(
    select VehicleDetails.Vehicle_Display_Name, year,
        Age = (YEAR(GETDATE()) - VehicleDetails.Year)
    from VehicleDetails
) r1
where Age between 15 and 25 


-- 30: Get the minimum, maximum, and average Engine CC across all vehicles
select min(VehicleDetails.Engine_CC) as minCC,
    max(VehicleDetails.Engine_CC) as MaxCC,
    AVG(VehicleDetails.Engine_CC) as avgCC
from VehicleDetails


-- 31: Find the vehicle(s) with the smallest engine (lowest CC)
select VehicleDetails.Vehicle_Display_Name 
from VehicleDetails
where Engine_CC = (select min(Engine_CC) from VehicleDetails)

-- 32: Find the vehicle(s) with the largest engine (highest CC)
select VehicleDetails.Vehicle_Display_Name 
from VehicleDetails
where Engine_CC = (select max(Engine_CC) from VehicleDetails)


-- 33: Get all vehicles with an engine smaller than the average CC
select VehicleDetails.Vehicle_Display_Name 
from VehicleDetails
where Engine_CC < (select AVG(Engine_CC) from VehicleDetails)

-- 34: Get all vehicles with an engine larger than the average CC
select VehicleDetails.Vehicle_Display_Name 
from VehicleDetails
where Engine_CC > (select AVG(Engine_CC) from VehicleDetails)

-- 35: Count how many vehicles have an engine above average CC
select count(*) as total from 
(
    select VehicleDetails.Vehicle_Display_Name 
    from VehicleDetails
    where Engine_CC > (select AVG(Engine_CC) from VehicleDetails)
) R1


-- 36: Get all distinct Engine CC values sorted from highest to lowest
select distinct VehicleDetails.Engine_CC from VehicleDetails
order by Engine_CC desc


-- 37: Get the top 3 largest distinct Engine CC values
select distinct top 3 (VehicleDetails.Engine_CC) from VehicleDetails

-- 38: Get all vehicles whose Engine CC is among the top 3 largest values
select VehicleDetails.Vehicle_Display_Name from VehicleDetails
where VehicleDetails.Engine_CC in 
(
    select distinct top 3 (VehicleDetails.Engine_CC) from VehicleDetails
)

-- 39: Get make name and display name for vehicles with the top 3 largest engine CC values
select distinct makes.Make, VehicleDetails.Vehicle_Display_Name, VehicleDetails.Engine_CC
from VehicleDetails
inner join 
makes on VehicleDetails.MakeID = makes.MakeID
where Engine_CC in 
(
    select distinct top 3 (VehicleDetails.Engine_CC) from VehicleDetails
)


-- 40: Get all distinct Engine CC values (no ordering)
select distinct VehicleDetails.Engine_CC from VehicleDetails

-- Helper: Check the overall CC range in the dataset
select min(VehicleDetails.Engine_CC), max(VehicleDetails.Engine_CC)
from VehicleDetails


-- 41: Assign a tax bracket to each distinct Engine CC value using CASE
-- Higher CC engines are taxed at higher rates
select Engine_CC,
    CASE
        WHEN Engine_CC between 0    and 1000 THEN 100
        WHEN Engine_CC between 1001 and 2000 THEN 200
        WHEN Engine_CC between 2001 and 4000 THEN 300
        WHEN Engine_CC between 4001 and 6000 THEN 400
        WHEN Engine_CC between 6001 and 8000 THEN 500
        WHEN Engine_CC > 8000               THEN 600    
        ELSE 0
    END as Tax
from 
(
    select distinct Engine_CC from VehicleDetails
) r1
order by Engine_CC desc


-- 42: Get the total number of doors manufactured by Ford across all its vehicles
select Makes.Make, sum(VehicleDetails.NumDoors) as totalNumDoors
from VehicleDetails
inner join 
makes on VehicleDetails.MakeID = makes.MakeID
group by makes.Make
having Make = 'Ford'
order by totalNumDoors desc


-- 43: Count how many distinct models each make offers
select Makes.Make, count(*) as TotalModelsPerMake
from Makes
inner join 
MakeModels on Makes.MakeID = MakeModels.MakeID
group by Makes.Make


-- 44: Get the top 3 makes with the most distinct models
select top 3 Makes.Make, count(*) as totalModels 
from Makes
inner join 
MakeModels on Makes.MakeID = MakeModels.MakeID
group by Makes.Make 
order by totalModels desc


-- 45: Find the highest model count any single make has
select max(NumberOfModels) as MaxNumberOfModels from 
(
    select Makes.Make, count(*) as NumberOfModels 
    from Makes
    inner join 
    MakeModels on Makes.MakeID = MakeModels.MakeID
    group by Makes.Make 
) r1


-- Returns all fuel types in a random order (useful for random sampling/testing)
select * from FuelTypes
order by NEWID()