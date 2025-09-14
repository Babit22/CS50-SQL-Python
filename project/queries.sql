-- In this SQL file, write (and comment!) the typical SQL queries users will run on your database

---Input values in the FSC Job cards table
insert into FSC(Job_card, zone,Org,Model,VIN,VIN_sale, service_type, JC_Open,JC_Close,Odometer,Amount)
Values
    (1002,'South','ChennaiMotors','Apache 160','TVS1231','2024-01-05','FSC1','2024-04-10','2024-04-12',1450, 2200.50),
    (1003,'North','PunjabiMotors','Apache 160','TVS1232','2024-01-25','FSC1','2024-04-15', '2024-04-19',2030, 1100 ),
    (1004, 'East', 'KolkataBikes', 'TVS125', 'TVS1233', '2024-01-10', 'FSC1', '2024-03-15', '2024-03-16', 1200, 950.00),
    (1005, 'West', 'AhmedabadAuto', 'TVS125', 'TVS1234', '2024-02-01', 'FSC1', '2024-05-05', '2024-05-06', 1100, 1150.00),
    (1006, 'West', 'AhmedabadAuto', 'TVS125', 'TVS1234', '2024-02-01', 'FSC1', '2024-06-01', '2024-06-02', 3700, 1250.00),
    (1007, 'North', 'RajputMotors', 'Apache 160', 'TVS1235', '2024-01-01', 'FSC1', '2024-04-10', '2024-04-11', 2000, 1050.00),
    (1008, 'North', 'RajputMotors', 'Apache 160', 'TVS1235', '2024-01-01', 'FSC2', '2024-07-10', '2024-07-11', 5200, 1550.00),
    (1009, 'South', 'ChennaiMotors', 'Apache 160', 'TVS1236', '2024-03-10', 'FSC1', '2024-04-15', '2024-04-16', 1400, 1000.00),
    (1010, 'East', 'BhubaneswarRiders', 'Apache 160', 'TVS1237', '2024-01-20', 'FSC1', '2024-03-25', '2024-03-26', 1600, 970.00),
    (1011, 'West', 'PuneSpeed', 'Apache 160', 'TVS1238', '2024-02-18', 'FSC1', '2024-04-22', '2024-04-23', 2900, 1120.00),
    (1012, 'West', 'PuneSpeed', 'Apache 160', 'TVS1238', '2024-02-18', 'FSC2', '2024-08-06', '2024-08-07', 7100, 1650.00),
    (1013, 'South', 'HyderabadBikes', 'Apache 160', 'TVS1239', '2024-01-15', 'FSC3', '2024-11-15', '2024-11-16', 9500, 1850.00),
    (1001, 'North', 'Gurgaon Motors', 'TVS Apache 160', 'TVS001', '2024-01-05', 'FSC1', '2024-03-10', '2024-03-11', 1100, 950.00),
    (1002, 'West', 'Noida Wheels', 'TVS Apache 160', 'TVS001', '2024-01-05', 'FSC1', '2024-04-10', '2024-04-11', 1600, 990.00),
    (1003, 'West', 'Mumbai Wheels', 'Bajaj Pulsar 150', 'BAJ002', '2024-01-15', 'FSC1', '2024-03-15', '2024-03-16', 1000, 900.00),
    (1004, 'West', 'Mumbai Wheels', 'Bajaj Pulsar 150', 'BAJ002', '2024-01-15', 'FSC2', '2024-09-20', '2024-09-21', 6100, 1500.00),
    (1005, 'South', 'Chennai Bikes', 'Honda Shine 125', 'HON003', '2024-02-01', 'FSC1', '2024-03-01', '2024-03-02', 1000, 980.00),
    (1006, 'East', 'Patna Riders', 'Honda Shine 125', 'HON003', '2024-02-01', 'FSC1', '2024-04-01', '2024-04-02', 2100, 1000.00),
    (1007, 'East', 'Kolkata Riders', 'Yamaha FZ', 'YAM004', '2024-01-25', 'FSC1', '2024-03-10', '2024-03-11', 1300, 950.00),
    (1008, 'East', 'Kolkata Riders', 'Yamaha FZ', 'YAM004', '2024-01-25', 'FSC2', '2024-07-10', '2024-07-11', 5300, 1600.00),
    (1009, 'Central', 'Bhopal Speedsters', 'Suzuki Gixxer', 'SUZ005', '2024-03-10', 'FSC1', '2024-04-15', '2024-04-16', 1300, 960.00),
    (1010, 'Central', 'Bhopal Speedsters', 'Suzuki Gixxer', 'SUZ005', '2024-03-10', 'FSC2', '2024-09-15', '2024-09-16', 5800, 1650.00);

--- Else, you can use an insert csv command if you have your data in csv,
--- .import --csv --skip1 fscjobcarddata.csv FSC

---Input values in the FSC category table- which says which scheme is applicable from hich date for every model
Insert into FSC_category (Model, category, VIN_cutoff)
Values
    ('Apache 160', 'New', '2024-02-01'),
    ('TVS125', 'Old', NULL),
    ('Bajaj Pulsar 150', 'New', '2024-01-01'),
    ('Honda Shine 125', 'Old', NULL),
    ('Suzuki Gixxer', 'New', NULL),
    ('Yamaha FZ', 'HighCC', NULL);


--- Insert values into FSC scheme table - which gives the no. of days and km scheme applicable for each scheme
Insert into FSC_scheme (category, service_type, Daylimit, KMlimit)
Values
    ('Old', 'FSC1', 90, 1500),
    ('Old', 'FSC2', 190, 3000),
    ('Old', 'FSC3', 290, 4500),
    ('Old', 'FSC4', 390, 6000),
    ('Old', 'FSC5', 490, 7500),
    ('New', 'FSC1', 90, 1500),
    ('New', 'FSC2', 270, 5000),
    ('New', 'FSC3', 360, 7000),
    ('New', 'FSC4', 540, 10000),
    ('HighCC', 'FSC1', 90, 1500),
    ('HighCC', 'FSC2', 270, 5000),
    ('HighCC', 'FSC3', 540, 9000);


--- Check if FSC is claimed beyond the elibigibility-----

CREATE VIEW "FSC_Limits" AS
select  FSC.VIN, FSC.VIN_sale, FSC.service_type, FSC.JC_open, FSC.odometer, FSC.Amount,
FSC_category.category, FSC_category.VIN_cutoff,
FSC_scheme.KMlimit, FSC_scheme.Daylimit,
    CASE
        when FSC.VIN_sale > FSC_category.VIN_cutoff THEN
        FSC_category.category
        Else 'Old'
    End AS 'Applicable_scheme',
date(FSC.VIN_sale, '+' || FSC_scheme.Daylimit || ' days') AS FSC_Lastday,
    Case
        when FSC.Odometer > FSC_scheme.KMlimit THEN 'Exception'
        Else 'OK'
    End AS 'Within KMlimit?',
    Case
        when FSC.JC_open > date(FSC.VIN_sale, '+' || FSC_scheme.Daylimit || ' days') THEN 'Exception'
        Else 'ok'
    End AS 'Within Time limit?'

from FSC
left JOIN FSC_category ON
    FSC.model = FSC_category.model
left JOIN FSC_scheme ON
    (CASE
        when FSC.VIN_sale > FSC_category.VIN_cutoff THEN
        FSC_category.category
        Else 'Old'
    End) = FSC_scheme.category
    And FSC.service_type = FSC_scheme.service_type
;


------- Filter out exceptions -----

Select * from 'FSC_Limits'
where
    ((
        Case
        when FSC_limits.Odometer > FSC_limits.KMlimit THEN 'Exception'
        Else 'OK'
    End
    )= 'Exception'
OR
(Case
        when FSC_limits.JC_open > FSC_limits.FSC_Lastday THEN 'Exception'
        Else 'ok'
    End
) = 'Exception'
)

limit 3  ;

