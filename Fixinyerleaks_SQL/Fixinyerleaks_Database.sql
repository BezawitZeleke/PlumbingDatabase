
-- --------------------------------------------------------------------------------
-- Name: Bezawit Zeleke
-- Class: IT-111 SQL 1
-- Abstract: Final Project
-- ---------------------------------------------------------------------------------- 

-- --------------------------------------------------------------------------------
-- Options
-- --------------------------------------------------------------------------------
USE dbFixinyerleaks;   -- Get out of the master database
SET NOCOUNT ON;		-- Report only errors

-- --------------------------------------------------------------------------------
-- Drop Tables
-- --------------------------------------------------------------------------------
IF OBJECT_ID( 'TJobWorkers' )		IS NOT NULL DROP TABLE TJobWorkers
IF OBJECT_ID( 'TWorkerSkills' )		IS NOT NULL DROP TABLE TWorkerSkills
IF OBJECT_ID( 'TWorkers' )			IS NOT NULL DROP TABLE TWorkers
IF OBJECT_ID( 'TSkills' )			IS NOT NULL DROP TABLE TSkills

IF OBJECT_ID( 'TJobMaterials' )		IS NOT NULL DROP TABLE TJobMaterials
IF OBJECT_ID( 'TMaterials')			IS NOT NULL DROP TABLE TMaterials
IF OBJECT_ID( 'TVendors' )			IS NOT NULL DROP TABLE TVendors

IF OBJECT_ID( 'TJobs' )				IS NOT NULL DROP TABLE TJobs
IF OBJECT_ID( 'TCustomers' )		IS NOT NULL DROP TABLE TCustomers
IF OBJECT_ID( 'TServices' )			IS NOT NULL DROP TABLE TServices
IF OBJECT_ID( 'TStates' )			IS NOT NULL DROP TABLE TStates
IF OBJECT_ID( 'TStatuses' )			IS NOT NULL DROP TABLE TStatuses


-- --------------------------------------------------------------------------------
-- Create Database  
-- --------------------------------------------------------------------------------

CREATE TABLE TJobs
(
	 intJobID							INTEGER				NOT NULL
	,intCustomerID						INTEGER				NOT NULL
	,intStatusID						INTEGER				NOT NULL
	,intServiceID						INTEGER				NOT NULL
	,dtmStartDate						DATE				NOT NULL
	,dtmEndDate							DATE				NOT NULL
	,strJobDesc							VARCHAR(8000)		NOT NULL
	,CONSTRAINT TJobs_PK				PRIMARY KEY ( intJobID )
)

CREATE TABLE TCustomers
(
	  intCustomerID						INTEGER				NOT NULL
	 ,strFirstName						VARCHAR(255)		NOT NULL
	 ,strLastName						VARCHAR(255)		NOT NULL
	 ,strAddress						VARCHAR(255)		NOT NULL
	 ,strCity							VARCHAR(255)		NOT NULL
	 ,intStateID						INTEGER				NOT NULL
	 ,strZip							VARCHAR(255)		NOT NULL
	 ,strPhoneNumber					VARCHAR(255)		NOT NULL
	 ,strEmailAddress					VARCHAR(255)		NOT NULL
	 ,CONSTRAINT TCustomer_PK			PRIMARY KEY ( intCustomerID )
)

CREATE TABLE TStatuses
(
	 intStatusID						INTEGER				NOT NULL
	,strStatus							VARCHAR(255)		NOT NULL
	,CONSTRAINT TStatuses_PK			PRIMARY KEY ( intStatusID )
)

CREATE TABLE TJobMaterials
(
	 intJobMaterialID					INTEGER				NOT NULL
	,intJobID							INTEGER				NOT NULL
	,intMaterialID						INTEGER				NOT NULL
	,intQuantity						INTEGER				NOT NULL
	,CONSTRAINT TCustomerJobMaterials_PK PRIMARY KEY ( intJobMaterialID )
)

CREATE TABLE TMaterials
(
	 intMaterialID						INTEGER				NOT NULL
	,strDescription						VARCHAR(255)		NOT NULL
	,monRetailCost						MONEY				NOT NULL
	,monWholeSaleCost					MONEY				NOT NULL
	,intVendorID						INTEGER				NOT NULL
	,CONSTRAINT TMaterials_PK			PRIMARY KEY ( intMaterialID )
)

CREATE TABLE TVendors
(
	 intVendorID						INTEGER				NOT NULL
	,strVendorName						VARCHAR(255)		NOT NULL
	,strAddress							VARCHAR(255)		NOT NULL
	,strCity							VARCHAR(255)		NOT NULL
	,intStateID							INTEGER				NOT NULL
	,strZip								VARCHAR(255)		NOT NULL
	,strPhoneNumber						VARCHAR(255)		NOT NULL
	,CONSTRAINT TVendors_PK				PRIMARY KEY ( intVendorID )
)

CREATE TABLE TJobWorkers
(
	 intJobWorkerID						INTEGER				NOT NULL
	,intJobID							INTEGER				NOT NULL
	,intWorkerID						INTEGER				NOT NULL
	,intHoursWorked						INTEGER				NOT NULL
	,CONSTRAINT TCustomerJobWorkers_PK	PRIMARY KEY ( intJobWorkerID )
)

CREATE TABLE TWorkers
(
	 intWorkerID						INTEGER				NOT NULL
	 ,strFirstName						VARCHAR(255)		NOT NULL
	 ,strLastName						VARCHAR(255)		NOT NULL
	 ,strAddress						VARCHAR(255)		NOT NULL
	 ,strCity							VARCHAR(255)		NOT NULL
	 ,intStateID						INTEGER				NOT NULL
	 ,strZip							VARCHAR(255)		NOT NULL
	 ,strPhoneNumber					VARCHAR(255)		NOT NULL
	 ,dtmHireDate						DATE				NOT NULL
	 ,dtmTerminationDate				DATE				NOT NULL
	 ,monPayRate						MONEY				NOT NULL
	 ,monBillingRate					MONEY				NOT NULL
	 ,CONSTRAINT TWorkers_PK			PRIMARY KEY ( intWorkerID )
)

CREATE TABLE TWorkerSkills
(
	 intWorkerSkillID					INTEGER				NOT NULL
	,intWorkerID						INTEGER				NOT NULL
	,intSkillID							INTEGER				NOT NULL
	,CONSTRAINT	TWorkerSkills_PK		PRIMARY KEY ( intWorkerSkillID )
)

CREATE TABLE TSkills
(
	 intSkillID							INTEGER				NOT NULL
	,strSkill							VARCHAR(255)		NOT NULL
	,CONSTRAINT TSkills_PK				PRIMARY KEY ( intSkillID )
)

CREATE TABLE TStates
(
	 intStateID							INTEGER				NOT NULL
	,strState							VARCHAR(255)		NOT NULL
	,CONSTRAINT TStates_PK				PRIMARY KEY ( intStateID )
)

CREATE TABLE TServices
(
	 intServiceID						INTEGER				NOT NULL
	,strService							VARCHAR(255)		NOT NULL
	,CONSTRAINT TServices_PK			PRIMARY KEY ( intServiceID )
)

-- --------------------------------------------------------------------------------
-- Establish Referential Integrity  
-- --------------------------------------------------------------------------------
--
-- #	Child							Parent							Column
-- -	-----							------							---------
-- 1	TJobs							TCustomers						intCustomerID    
-- 2	TJobs							TStatuses						intStatusID  

-- 3	TCustomers						TStates							intStateID  

-- 4	TJobMaterials					TJobs							intJobID 
-- 5	TJobMaterials					TMaterials						intMaterialID  

-- 6	TMaterials						TVendors						intVendorID  

-- 7	TVendors						TStates							intStateID   

-- 8	TJobWorkers						TJobs							intJobID  
-- 9	TJobWorkers						TWorkers						intWorkerID  

-- 10	TWorkers						TStates							intStateID   

-- 11	TWorkerSkills					TWorkers						intWorkerID   
-- 12	TWorkerSkills					TSkills							intSkillID   

-- 13	TJobs							TServices						intServiceID

-- 1
ALTER TABLE TJobs ADD CONSTRAINT TJobs_TStatuses_FK
FOREIGN KEY ( intStatusID ) REFERENCES TStatuses ( intStatusID )

-- 2
ALTER TABLE TJobs ADD CONSTRAINT TJobs_TCustomers_FK
FOREIGN KEY ( intCustomerID ) REFERENCES TCustomers ( intCustomerID )

-- 3
ALTER TABLE TCustomers ADD CONSTRAINT TCustomers_TStates_FK
FOREIGN KEY ( intStateID ) REFERENCES TStates ( intStateID )

-- 4
ALTER TABLE TJobMaterials ADD CONSTRAINT TJobMaterials_TJobs_FK
FOREIGN KEY ( intJobID ) REFERENCES TJobs ( intJobID )

-- 5
ALTER TABLE TJobMaterials ADD CONSTRAINT TJobMaterials_TMaterials_FK
FOREIGN KEY ( intMaterialID ) REFERENCES TMaterials ( intMaterialID )

-- 6
ALTER TABLE TMaterials ADD CONSTRAINT TMaterials_TVendors_FK
FOREIGN KEY ( intVendorID ) REFERENCES TVendors ( intVendorID )

-- 7
ALTER TABLE TVendors ADD CONSTRAINT TVendors_TStates_FK
FOREIGN KEY ( intStateID ) REFERENCES TStates ( intStateID )

-- 8
ALTER TABLE TJobWorkers ADD CONSTRAINT TJobWorkers_TJobs_FK
FOREIGN KEY ( intJobID ) REFERENCES TJobs ( intJobID )

-- 9
ALTER TABLE TJobWorkers ADD CONSTRAINT TJobWorkers_TWorkers_FK
FOREIGN KEY ( intWorkerID ) REFERENCES TWorkers ( intWorkerID )

-- 10
ALTER TABLE TWorkers ADD CONSTRAINT TWorkers_TStates_FK
FOREIGN KEY ( intStateID ) REFERENCES TStates ( intStateID )

-- 11
ALTER TABLE TWorkerSkills ADD CONSTRAINT TWorkerskills_TWorkers_FK
FOREIGN KEY ( intWorkerID ) REFERENCES TWorkers ( intWorkerID )

-- 12
ALTER TABLE TWorkerSkills ADD CONSTRAINT TWorkerskills_TSkills_FK
FOREIGN KEY ( intSkillID ) REFERENCES TSkills ( intSkillID )

-- 13
ALTER TABLE TJobs ADD CONSTRAINT TJobs_TServices_FK
FOREIGN KEY ( intServiceID ) REFERENCES TServices ( intServiceID )


-- --------------------------------------------------------------------------------
-- Add Records into Skills
-- --------------------------------------------------------------------------------
INSERT INTO TSkills ( intSkillID, strSkill )
VALUES	 ( 1, 'Pipe Fitting' )
		,( 2, 'Welding' )
		,( 3, 'General Plumbing' )
		,( 4, 'Sewer Cleanout')
		,( 5, 'Plumbing Design')


-- --------------------------------------------------------------------------------
-- Add Records into Statuses
-- --------------------------------------------------------------------------------
INSERT INTO TStatuses ( intStatusID, strStatus )
VALUES	 ( 1, 'Open' )
		,( 2, 'In Process' )
		,( 3, 'Complete' )
		
-- --------------------------------------------------------------------------------
-- Add Records into States
-- --------------------------------------------------------------------------------
INSERT INTO TStates ( intStateID, strState )
VALUES	 ( 1, 'Ohio' )
		,( 2, 'Kentucky' )
		,( 3, 'Indiana' )

-- --------------------------------------------------------------------------------
-- Add Records into Services
-- --------------------------------------------------------------------------------
INSERT INTO TServices ( intServiceID, strService)
VALUES	 ( 1, 'Installation, Inspection, Replacement' )
		,( 2, 'Toilet Repair' )
		,( 3, 'Leak Repair' )
		,( 4, 'Drain Cleaning' )
		,( 5, 'Pipe Repair and Replacement' )
		,( 6, 'Sewer Repair' )
		,( 7, 'Water Heater Services' )

-- --------------------------------------------------------------------------------
-- Add Records into Customers
-- --------------------------------------------------------------------------------
INSERT INTO TCustomers( intCustomerID, strFirstName, strLastName, strAddress, strCity, intStateID, strZip, strPhoneNumber, strEmailAddress )
VALUES	 ( 1, 'Bob', 'Nields', '8741 Rosebrook Drive', 'Cincinnati', 1, '41042', '5137602063', 'bnields@gmail.com')
		,( 2, 'Jay', 'Graue', '1111 SHDHS Drive', 'Florence', 2, '41042', '8597602222', 'jgraue@gmail.com')
		,( 3, 'Mary', 'Beimesch', '4444 Tobertge Drive', 'Cincinnati', 1, '41012', '5137603333', 'mb@gmail.com')
		,( 4, 'Tony', 'Hardan', '3222 Main Street', 'Ft. Thomas', 2, '41018', '8592222063', 'thardon@gmail.com')
		,( 5, 'Iwana', 'Bucks', '2442 Track', 'Cincinanti', 1, '41018', '5132222363', 'iwana@gmail.com')
		,( 6, 'Sydney', 'Nye', '1111 SHDHS Drive', 'Florence', 2, '41042', '8597702222', 'snye@gmail.com')
		,( 7, 'Libby', 'Leedom', '4444 Tobertge Drive', 'Hebron', 2, '41012', '8597603533', 'll@gmail.com')
		,( 8, 'Lee', 'Ransdell', '2221 Main Street', 'Cincinnati', 1, '41018', '5132222663', 'leer@gmail.com')
		,( 9, 'Mike', 'Driscoll', '2221 Track', 'Aurora', 3, '41018', '8122222963', 'md@gmail.com')
		,( 10, 'Tom', 'Ruberg', '2212 Main Street', 'Ft. Thomas', 2, '41018', '8592222093', 'rubergt@gmail.com')
		
-- --------------------------------------------------------------------------------
-- Add Records into Jobs  - NOTE: 1/1/2099 means the job has not completed 
-- --------------------------------------------------------------------------------
INSERT INTO TJobs ( intJobID, intCustomerID ,intStatusID, intServiceID, dtmStartDate, dtmEndDate, strJobDesc)
VALUES	 ( 1, 1, 2, 1, '12/06/2022', '01/01/2099', 'New Hot Water Heater' )
		,( 2, 2, 3, 3, '1/1/2022', '2/1/2022', 'Leaky faucet' )
		,( 3, 2, 3, 4, '10/1/2021', '10/2/2021', 'Clogged Dish Washer' )
		,( 4, 3, 3, 1, '3/1/2021', '3/1/2021', 'New toilet' )
		,( 5, 4, 1, 1, '12/6/2022', '1/1/2099', 'Kitchen Remodel')
		,( 6, 6, 3, 5,  '9/2/2022', '9/3/2022', 'Busted Pipe')
		,( 7, 6, 3, 7, '7/3/2022', '7/4/2022', 'Hot Water Heater Emergency')
		,( 8, 8, 2, 1, '12/3/2022', '1/1/2099', 'New House Plumbing Install')
		,( 9, 9, 1, 6, '12/7/2022', '1/1/2099', 'Toilet Overflow')
		,( 10, 9, 3, 1, '7/1/2021', '7/1/2021', 'Install Water Softener')
		,( 11, 10, 2, 5, '12/7/2022', '1/1/2099', 'Frozen Pipes')
		,( 12, 1, 3, 1, '6/7/2022', '6/9/2022', 'Bathroom Remodel')
		,( 13, 1, 3, 3, '5/7/2022', '6/9/2022', 'Shower Head Leak')

		 
-- --------------------------------------------------------------------------------
-- Add Records into Vendors
-- --------------------------------------------------------------------------------
INSERT INTO TVendors ( intVendorID, strVendorName, strAddress, strCity, intStateID, strZip, strPhoneNumber )
VALUES	 ( 1, 'Plumbing R Us', '888 Industrial Road', 'Covington', 2, '43033', '8597603311' )
		, ( 2, 'Supplies for Water', '666888 Flood Road', 'Cincinnati', 1, '43033', '5137701111' )
		, ( 3, 'Stuff for Outhouse', '88844 Smelly Ct', 'Cincinnati', 1, '43033', '5137603311' )
		, ( 4, 'Heaters for Water', '8844 HotWater Ct', 'Cincinnati', 1, '43033', '5137605511' )

-- --------------------------------------------------------------------------------
-- Add Records into Materials (NOTE:  retail cost is what is charged to customer.
--  wholesale cost is how much vendor charges Fixenyerleaks 
-- --------------------------------------------------------------------------------
INSERT INTO TMaterials ( intMaterialID, strDescription, monRetailCost, monWholesaleCost, intVendorID )
VALUES	 ( 1, '3 ft Copper Pipe', 5.00, 3.00, 1)
		,( 2, '5 ft Cooper Pipe', 7.00, 5.00, 1)
		,( 3, '10 ft Cooper Pipe', 10.00, 5.00, 1)
		,( 4, 'Copper Elbow', 1.00, .50, 1)
		,( 5, '10 Ft PVC Drain Pipe', 7.00, 3.00, 2)
		,( 6, 'PVC Drain Elbow', 10.00, 7.00, 2)
		,( 7, 'Toilet', 75.00, 35.00, 3)
		,( 8, 'Bidet', 125.00, 75.00, 3)
		,( 9, '5 foot Chrome Pipe', 15.00, 8.00, 3)
		,(10, 'Chrome Elbow', 10.00, 6.00, 3)
		,(11, '100 Gallon Hot Water Heater', 650.00, 400.00, 4)
		,(12, '50 Gallon Hot Water Heater', 500.00, 300.00, 4)
		,(13, 'Tankless Hot Water Heater', 1650.00, 1000.00, 4)
		,(14, '1/2" Washer', .50, .25, 1)
		,(15, '1" Washer', .75, .50, 1)
		,(16, '1/4" Washer', .25, .10, 1)
		,(17, 'Water Softener', 700.00, 250.00, 4)

-- --------------------------------------------------------------------------------
-- Add Records into Type of Workers  -- if not terminated then date is 1/1/2099
-- --------------------------------------------------------------------------------
INSERT INTO TWorkers ( intWorkerID, strFirstName, strLastName, strAddress, strCity, intStateID, strZip, strPhoneNumber, dtmHireDate, dtmTerminationDate, monBillingRate, monPayRate )
VALUES	 ( 1, 'Buck', 'Crac', '8888 Leaky Lane', 'Florence', 2, '41042', '8596664444', '11/1/2021', '01/01/2099', 50.00, 30.00)
        ,( 2, 'Sloe', 'Dripper', '8888 CloggedUp Lane', 'Cincinnati', 1, '41052', '5136664444', '1/1/2021', '01/01/2099', 40.00, 25.00)
		,( 3, 'Iwanna', 'Washer', '8448 Bonedry Road', 'Cincinnati', 1, '41052', '5135664444', '1/1/2000', '12/01/2021', 75.00, 50.00)
		,( 4, 'Bob', 'Onwattier', '8348 Mildduex Court', 'Erlanger', 1, '41032', '8595664444', '1/1/2010', '01/01/2099', 75.00, 50.00)
		,( 5, 'Bloke', 'Enpipe', '88 CewerlineCourt', 'Cincinnati', 2, '41032', '5135666644', '1/1/2010', '01/01/2099', 75.00, 50.00)
		,( 6, 'Steedy', 'Flough', '88 Outofnames Lane', 'Cincinnati', 2, '41032', '5135666644', '1/1/2000', '10/01/2021', 100.00, 75.00)
		,( 7, 'Lacky', 'Schills', '777 Loser Lane', 'Erlanger', 2, '41032', '5135666644', '1/1/2000', '10/01/2021', 40.00, 25.00)
		
-- --------------------------------------------------------------------------------
-- Add Records into JobWorkers
-- --------------------------------------------------------------------------------
INSERT INTO TJobWorkers (intJobWorkerID, intJobID, intWorkerID, intHoursWorked)
VALUES	 ( 1, 1, 1, 5)
		,( 2, 1, 4, 5)
		,( 3, 2, 5, 2)
		,( 4, 3, 3, 6)
		,( 5, 4, 6, 5)
		,( 6, 6, 1, 2)
		,( 7, 7, 5, 4)
		,( 8, 8, 2, 8)
		,( 9, 8, 4, 12)
		,( 10, 8, 1, 4)
		,( 11, 10, 6, 5)
		,( 12, 11, 4, 2)
		,( 13, 12, 2, 7)
		,( 14, 12, 1, 8)
		,( 15, 13, 1, 12)

-- --------------------------------------------------------------------------------
-- Add Records into WorkerSkills
-- --------------------------------------------------------------------------------
INSERT INTO TWorkerSkills (intWorkerSkillID, intWorkerID, intSkillID)
VALUES	 ( 1, 1, 1)
		,( 2, 1, 4)
		,( 3, 1, 3)
		,( 4, 1, 2)
		,( 5, 2, 3)
		,( 6, 2, 1)
		,( 7, 3, 5)
		,( 8, 3, 1)
		,( 9, 3, 3)
		,( 10, 4, 2)
		,( 11, 4, 3)
		,( 12, 4, 4)
		,( 13, 5, 5)
		,( 14, 5, 3)
		,( 15, 5, 1)
		,( 16, 5, 2)
		,( 17, 6, 1)
		,( 18, 6, 2)
		,( 19, 6, 5)

-- --------------------------------------------------------------------------------
-- Add Records into JobMaterials
-- --------------------------------------------------------------------------------
INSERT INTO TJobMaterials (intJobMaterialID, intJobID, intMaterialID, intQuantity)
VALUES	 ( 1, 1, 11, 1)
		,( 2, 1, 2, 3)
		,( 3, 1, 4, 5)
		,( 4, 1, 14, 6)
		,( 5, 2, 16, 2)
		,( 6, 4, 7, 1)
		,( 7, 4, 15, 4)
		,( 8, 5, 3, 8)
		,( 9, 5, 5, 5)
		,( 10, 5, 14, 14)
		,( 11, 5, 4, 10)
		,( 12, 6, 1, 1) 
		,( 13, 7, 12, 1)
		,( 14, 7, 2, 2)
		,( 15, 7, 14, 8)
		,( 16, 8, 3, 40)
		,( 17, 8, 11, 1) 
		,( 18, 8, 4, 40)
		,( 19, 8, 7, 3) 
		,( 20, 8, 10, 3)
		,( 21, 8, 8, 1)
		,( 22, 8, 9, 6)
		,( 23, 8, 14, 60)  
		,( 24, 10, 17, 1)
		,( 25, 10, 3, 1)
		,( 26, 12, 7, 1) 
		,( 27, 12, 8, 1)  
		,( 28, 12, 3, 10) 
		,( 29, 12, 14, 20) 
		,( 30, 12, 9, 1)
		,( 31, 12, 10, 1)  
-- --------------------------------------------------------------------------------
-- Select Statement 
-- --------------------------------------------------------------------------------
-- Query #1 (Difficulty Level: #1)
-- Query Type: JOIN, WHERE, ORDER BY
-- --------------------------------------------------------------------------------
--1 Write a query to list all jobs that are In Process.
--Include the Job ID and Description, Customer ID and name, and the start date.
--Order by Job ID.

SELECT TJ.intJobID, TJ.strJobDesc, TC.intCustomerID, TC.strFirstName, TC.strLastName, TJ.dtmStartDate
FROM TJobs AS TJ JOIN TCustomers AS TC
		ON TC.intCustomerID = TJ.intCustomerID

	 JOIN TStatuses As TST
		ON TST.intStatusID = TJ.intStatusID
WHERE TST.strStatus = 'In Process'
ORDER BY TJ.intJobID

-- --------------------------------------------------------------------------------
-- Query #2 (Difficulty Level: #1)
-- Query Type: JOIN, Aggregate (SUM), WHERE, GROUP BY, ORDER BY 
-- --------------------------------------------------------------------------------
--3 Write a query to list the total cost for all materials for each completed job for all customers.

SELECT TJ.intJobID, SUM ((TM.monRetailCost )* TJM.intQuantity) As TotalCost
FROM TJobs AS TJ JOIN TCustomers AS TC
		ON TC.intCustomerID = TJ.intCustomerID

	 JOIN TJobMaterials As TJM
		ON TJ.intJobID = TJM.intJobID

	 JOIN TMaterials As TM
		ON TM.intMaterialID = TJM.intMaterialID

	 JOIN TStatuses As TST
		ON TST.intStatusID = TJ.intStatusID
WHERE TST.strStatus = 'Complete'
GROUP BY TJ.intJobID
ORDER BY TJ.intJobID
-- --------------------------------------------------------------------------------
-- Query #3 (Difficulty Level: #1)
-- Query Type: Single Table, Subquery, WHERE, ORDER BY
-- --------------------------------------------------------------------------------
--6(Level #1)
--Write a query that lists all materials that have not been used on any jobs.
--Include Material ID and Description.
--Order by Material ID.

SELECT TM.intMaterialID, TM.strDescription
FROM TMaterials As TM 
WHERE TM.intMaterialID NOT IN
		(SELECT TJM.intMaterialID
		FROM TJobMaterials AS TJM)
ORDER BY TM.intMaterialID

-- --------------------------------------------------------------------------------
-- Query #4 (Difficulty Level: #1)
-- Query Type: JOIN, WHERE, Like, ORDER BY
-- --------------------------------------------------------------------------------
--7.	(Level #1)
--Write a query that lists all customers (once) from the 513 area code whose jobs were worked on by 
--currently employed workers whose skills include “Pipe Fitting”.

SELECT DISTINCT TC.intCustomerID, TC.strFirstName, TC.strLastName
FROM TCustomers AS TC JOIN TJobs AS TJ
		ON TC.intCustomerID = TJ.intCustomerID 

	JOIN TJobWorkers As TJW
		ON TJ.intJobID = TJW.intJobID

	JOIN TWorkers As TW
		ON TJW.intWorkerID = TW.intWorkerID

	JOIN TWorkerSkills As TWS
		ON TWS.intWorkerID = TW.intWorkerID
		
	JOIN TSkills As TSK
		ON TSK.intSkillID = TWS.intSkillID
		
WHERE TC.strPhoneNumber Like '513%'
	And TSK.strSkill = 'Pipe Fitting'
	AND TW.dtmTerminationDate = '01/01/2099'
ORDER BY TC.intCustomerID
 
-- --------------------------------------------------------------------------------
-- Query #5 (Difficulty Level: #1)
-- Query Type: JOIN, Aggregate (COUNT), WHERE, GROUP BY, ORDER BY 
-- --------------------------------------------------------------------------------
--8.	(Level #1)
--Create a query that lists all workers with a skill of “Welding”, their hire date, 
--and the total number of jobs that they worked on.
--List the Skill ID and description with each row.
--Order by Worker ID.
SELECT TW.intWorkerID,TW.strFirstName,TW.strLastName,TW.dtmHireDate,TSK.intSkillID,TSK.strSkill, COUNT(TJ.intJobID) AS TotalJobs 
FROM TWorkers As TW JOIN TJobWorkers As TJW
		ON TJW.intWorkerID = TW.intWorkerID

	JOIN TWorkerSkills As TWS
		ON TWS.intWorkerID = TW.intWorkerID
		
	JOIN TSkills As TSK
		ON TSK.intSkillID = TWS.intSkillID

	JOIN TJobs As TJ
		ON TJ.intJobID = TJW.intJobID
WHERE TSK.strSkill = 'Welding'
GROUP BY TW.intWorkerID,TW.strFirstName,TW.strLastName,TW.dtmHireDate,TSK.intSkillID,TSK.strSkill
ORDER BY TW.intWorkerID
		
-- --------------------------------------------------------------------------------
-- Query #6 (Difficulty Level: #1)
-- Query Type: JOIN, Aggregate (SUM,COUNT), GROUP BY, HAVING, ORDER BY 
-- --------------------------------------------------------------------------------
--9.	(Level #1)
--Create a query that lists all workers who worked a total of 15 or more hours across all jobs they worked on.
--Include the Worker ID, Worker Name, the total number of hours worked, and the number of jobs they worked on.
--Order the results by Worker ID.
SELECT TW.intWorkerID,TW.strFirstName,TW.strLastName,Sum(TJW.intHoursWorked) As HoursWorked, COUNT(TJ.intJobID) AS TotalJobs 
FROM TWorkers As TW JOIN TJobWorkers As TJW
		ON TJW.intWorkerID = TW.intWorkerID

	JOIN TJobs As TJ
		ON TJ.intJobID = TJW.intJobID
GROUP BY TW.intWorkerID,TW.strFirstName,TW.strLastName
HAVING Sum(TJW.intHoursWorked) >= 15
ORDER BY TW.intWorkerID

-- --------------------------------------------------------------------------------
-- Query #7 (Difficulty Level: #1)
-- Query Type: JOIN, WHERE, Like, ORDER BY 
-- --------------------------------------------------------------------------------
--11.	(Level #1)
--Write a query that lists all customers who are located on “Main Street”.
--Include the Customer ID and full address.
--Order by Customer ID.
SELECT TC.intCustomerID, TC.strFirstName, TC.strLastName, TC.strAddress, TC.strCity, TS.strState, TC.strZip
FROM TCustomers AS TC JOIN TStates AS TS
		ON TC.intStateID = TS.intStateID 		
WHERE TC.strAddress Like '%Main Street'
ORDER BY TC.intCustomerID

-- --------------------------------------------------------------------------------
-- Query #8 (Difficulty Level: #1)
-- Query Type: JOIN, Aggregate (COUNT), GROUP BY, HAVING, ORDER BY 
-- --------------------------------------------------------------------------------
--13.	(Level #1)
--Create a query to list workers that worked on three or more jobs for the same customer.
--List Worker Name, Customer Name, and the number of jobs.
SELECT TW.strFirstName,TW.strLastName, TC.strFirstName As CustomerFirstName,TC.strLastName As CustomerLastName,
	   COUNT(TJ.intJobID) AS TotalJobs 
FROM TWorkers As TW JOIN TJobWorkers As TJW
		ON TJW.intWorkerID = TW.intWorkerID

	JOIN TJobs As TJ
		ON TJ.intJobID = TJW.intJobID

	JOIN TCustomers AS TC
		ON TC.intCustomerID = TJ.intCustomerID 
GROUP BY TW.strFirstName,TW.strLastName, TC.strFirstName,TC.strLastName
HAVING COUNT(TJ.intJobID) >= 3
ORDER BY TW.strFirstName
-- --------------------------------------------------------------------------------
-- Query #9 (Difficulty Level: #1)
-- Query Type: LEFT JOIN, Aggregate (COUNT),GROUP BY, ORDER BY 
-- --------------------------------------------------------------------------------
--14.	(Level #1)
--Create a query to list all workers and their total number of skills.
--Any worker with no skills should be included with a total number of skills = 0.
--Order by Worker ID.
--List Worker’s Name and Total # of Skills.
SELECT TW.intWorkerID,TW.strFirstName,TW.strLastName,COUNT(TSK.intSkillID) AS TotalSkills 
FROM TWorkers As TW LEFT JOIN TWorkerSkills As TWS
		ON TWS.intWorkerID = TW.intWorkerID
		
	 LEFT JOIN TSkills As TSK
		ON TSK.intSkillID = TWS.intSkillID

GROUP BY TW.intWorkerID,TW.strFirstName,TW.strLastName
ORDER BY TW.intWorkerID
-- --------------------------------------------------------------------------------
-- Query #10 (Difficulty Level: #1)
-- Query Type: LEFT JOIN, Aggregate (COUNT),GROUP BY, ORDER BY 
-- --------------------------------------------------------------------------------
--15.	(Level #1)
--Write a query that will show total jobs per service.
--If a service did not have jobs associated with it, total jobs should be 0.
--List Service and Total Jobs for that Service.
SELECT TSV.strService, COUNT(TJ.intJobID) AS TotalJobs 
FROM TServices AS TSV LEFT JOIN TJobs As TJ
		ON TSV.intServiceID = TJ.intServiceID

GROUP BY TSV.intServiceID, TSV.strService
ORDER BY TSV.strService
-- --------------------------------------------------------------------------------
-- Query #11 (Difficulty Level: #2)
-- Query Type: JOIN, Aggregate (SUM),WHERE, GROUP BY, ORDER BY 
-- --------------------------------------------------------------------------------
--2.	(Level #2)
--Write a query to list all complete jobs for Sydney Nye and the materials used on each job.
--Include the quantity, the individual material cost, and total cost for each material on each job.
--Order by Job ID and Material ID.

SELECT TJ.intJobID, TM.intMaterialID, TM.strDescription,TJM.intQuantity, TM.monRetailCost, 
		SUM(TJM.intQuantity * TM.monRetailCost) AS TotalCost
FROM TJobs AS TJ JOIN TCustomers AS TC
		ON TC.intCustomerID = TJ.intCustomerID

	 JOIN TJobMaterials As TJM
		ON TJ.intJobID = TJM.intJobID

	 JOIN TMaterials As TM
		ON TM.intMaterialID = TJM.intMaterialID

	 JOIN TStatuses As TST
		ON TST.intStatusID = TJ.intStatusID
		
WHERE TC.strFirstName+' '+ TC.strLastName = 'Sydney Nye'
	AND TST.strStatus = 'Complete'
GROUP BY TJ.intJobID, TM.intMaterialID, TM.strDescription,TJM.intQuantity, TM.monRetailCost
ORDER BY TJ.intJobID, TM.intMaterialID
-- --------------------------------------------------------------------------------
-- Query #12 (Difficulty Level: #2)
-- Query Type: JOIN, Aggregate (COUNT),YEAR,WHERE, GROUP BY, ORDER BY 
-- --------------------------------------------------------------------------------
--4.	(Level #2)
--Write a query to list First Name, Last Name, and Termination Date of all workers whose employment ended in 2021 
--and the total jobs they worked on during that year.
SELECT TW.strFirstName,TW.strLastName, TW.dtmTerminationDate, COUNT(TJ.intJobID) AS TotalJobs 
FROM TWorkers As TW JOIN TJobWorkers As TJW
		ON TJW.intWorkerID = TW.intWorkerID

	JOIN TJobs As TJ
		ON TJ.intJobID = TJW.intJobID
WHERE YEAR(dtmTerminationDate)= 2021
GROUP BY TW.strFirstName,TW.strLastName, TW.dtmTerminationDate 
ORDER BY TW.strFirstName

-- --------------------------------------------------------------------------------
-- Query #13 (Difficulty Level: #3)
-- Query Type: JOIN, Aggregate (COUNT,MIN, MAX,AVG),GROUP BY, ORDER BY 
-- --------------------------------------------------------------------------------
--5.	(Level #3)
--Write a query to list all jobs that have work entered for them.
--Include the Job ID, Job Description, and Job Status Description.
--List the total hours worked for each job with the lowest, highest, and average hourly billing rate.
--The average hourly billing rate should be weighted based on the number of hours worked at that rate.
--SELECT TJ.intJobID
--	  ,TJ.strJobDesc
--	  ,TST.strStatus
--	  ,SUM(TJW.intHoursWorked) AS TotalHours
--	  ,MIN(TW.monBillingRate) AS LowestBillingRate
--	  ,MAX(TW.monBillingRate) AS HighestBillingRate
--	  ,SUM(TJW.intHoursWorked * TW.monBillingRate)*1/SUM(TJW.intHoursWorked)AS AverageBillingRate
--FROM TJobs As TJ JOIN TJobWorkers As TJW
--		ON TJ.intJobID = TJW.intJobID
--	JOIN TWorkers As TW
--		ON TJW.intWorkerID = TW.intWorkerID

--	JOIN TStatuses As TST
--		ON TST.intStatusID = TJ.intStatusID
--GROUP BY TJ.intJobID, TJ.strJobDesc,TST.strStatus
--ORDER BY TJ.intJobID
-- --------------------------------------------------------------------------------
-- Query #13 (Difficulty Level: #3)
-- Query Type: JOIN,YEAR,MONTH,ORDER BY 
-- --------------------------------------------------------------------------------
--12.	(Level #3)
--Write a query to list completed jobs that started and ended in the same month and year.
--List Job, Job Status, Start Date, and End Date.
--Hint: You may use the functions MONTH() and YEAR(). 
SELECT TJ.intJobID, TST.strStatus,TJ.dtmStartDate,TJ.dtmEndDate
FROM TJobs As TJ JOIN TStatuses As TST
		ON TST.intStatusID = TJ.intStatusID
WHERE YEAR(dtmStartDate)= YEAR(dtmEndDate)
  AND MONTH(dtmStartDate)= MONTH(dtmEndDate)
ORDER BY TJ.intJobID
-- --------------------------------------------------------------------------------
-- Query #14 (Difficulty Level: #3)
-- Query Type: JOIN,YEAR,WHERE, NOT IN, ORDER BY 
-- --------------------------------------------------------------------------------
--20.	(Level #3)
--Write a query that shows only customers who had jobs that started in 2021, but not in 2022.

SELECT TC.intCustomerID, TC.strFirstName, TC.strLastName
FROM TCustomers AS TC JOIN TJobs AS TJ
		ON TC.intCustomerID = TJ.intCustomerID 	
WHERE YEAR(dtmStartDate)= 2021
AND TC.intCustomerID NOT IN 
      (SELECT intCustomerID
      FROM TJobs
      WHERE YEAR(dtmStartDate) = 2022)
ORDER BY TC.intCustomerID