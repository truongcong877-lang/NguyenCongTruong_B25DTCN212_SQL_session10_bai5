create database bai5;
use bai5;

create table Records_North (
    ID int,
    Patient_Name varchar(100),
    Diagnosis varchar(255),
    Date date
);

create table Records_South (
    ID int,
    Patient_Name varchar(100),
    Diagnosis varchar(255),
    Date date
);

insert into Records_North values
(1, 'Nguyen Van A', 'Flu', '2026-01-10'),
(2, 'Tran Thi B', 'Covid-19', '2026-02-15'),
(3, 'Le Van C', 'Diabetes', '2026-03-20');

insert into Records_South values
(1, 'Nguyen Van A', 'Flu', '2026-01-12'),
(4, 'Pham Thi D', 'Asthma', '2026-02-18'),
(5, 'Hoang Van E', 'Hypertension', '2026-03-25');

create view National_Record_View as
select 
    ID,
    Patient_Name,
    Diagnosis,
    Date,
    'North' as Branch_Name
from Records_North
union all
select 
    ID,
    Patient_Name,
    Diagnosis,
    Date,
    'South' as Branch_Name
from Records_South;

select * from National_Record_View;