create database delivery_service
use delivery_service
create table couriers(
    id int auto_increment primary key,
    name varchar(100) unique not null,
    phone varchar(20) not null,
    vehicle_type enum('motorcycle', 'car') not null,
    description text
);

create table deliveries(
    id int auto_increment primary key,
    name varchar(100) unique not null,
    phone varchar(20) not null,
    vehicle_type enum('motorcycle', 'car') not null,
    description text,
    order_reference varchar(50) not null,
    amount decimal(10,2) not null check ( amount > 0 ),
    status enum('pending', 'delivered') not null,
    delivery_date date not null,
    courier_id int not null,

    foreign key (courier_id) references couriers(id)
);
select * from couriers
insert into couriers (name, phone, vehicle_type, description)
values ("zakaria", "0669977728", "motorcycle", "Experienced courier"),
       ("nidal", "0772905261", "car", "fast delivery"),
       ("jawad", "0644751343", "car", "city delivery"),
       ("mohemed", "0688725681", "motorcycle", "Relieble courier"),
       ("Omar", "0645678901", "car", "Professional courier"),
       ("Salma", "0667890123", "car", "Delivery specialist")

select * from deliveries
describe deliveries
insert into deliveries (order_reference, description, amount, status, delivery_date, courier_id)
values ('CMD001', 'Food delivery', 120.00, 'delivered', '2026-01-05', 1),
('CMD002', 'Clothes delivery', 250.00, 'pending', '2026-01-08', 2),
('CMD003', 'Electronics delivery', 750.00, 'delivered', '2026-01-12', 3),
('CMD004', 'Book delivery', 80.00, 'delivered', '2026-02-03', 4),
('CMD005', 'Furniture delivery', 1200.00, 'pending', '2026-02-07', 5),
('CMD006', 'Food delivery', 150.00, 'delivered', '2026-02-15', 6),
('CMD007', 'Phone delivery', 950.00, 'delivered', '2026-03-02', 1),
('CMD008', 'Shoes delivery', 300.00, 'pending', '2026-03-06', 2),
('CMD009', 'Laptop delivery', 1800.00, 'delivered', '2026-03-10', 3),
('CMD010', 'Document delivery', 50.00, 'delivered', '2026-03-18', 4),
('CMD011', 'Grocery delivery', 200.00, 'pending', '2026-04-04', 5),
('CMD012', 'Watch delivery', 600.00, 'delivered', '2026-04-09', 6),
('CMD013', 'TV delivery', 2200.00, 'delivered', '2026-04-15', 1),
('CMD014', 'Medicine delivery', 90.00, 'pending', '2026-04-21', 2),
('CMD015', 'Computer delivery', 1400.00, 'delivered', '2026-05-02', 3),
('CMD016', 'Pizza delivery', 100.00, 'delivered', '2026-05-08', 4),
('CMD017', 'Table delivery', 850.00, 'pending', '2026-05-14', 5),
('CMD018', 'Bag delivery', 180.00, 'delivered', '2026-05-20', 6),
('CMD019', 'Printer delivery', 700.00, 'delivered', '2026-06-03', 1),
('CMD020', 'Flower delivery', 60.00, 'pending', '2026-06-11', 2),
('CMD021', 'Monitor delivery', 1100.00, 'delivered', '2026-06-17', 3),
('CMD022', 'Toy delivery', 130.00, 'delivered', '2026-07-01', 4),
('CMD023', 'Sofa delivery', 2500.00, 'pending', '2026-07-07', 5),
('CMD024', 'Cake delivery', 170.00, 'delivered', '2026-07-13', 6),
('CMD025', 'Keyboard delivery', 220.00, 'delivered', '2026-08-02', 1),
('CMD026', 'Bicycle delivery', 900.00, 'pending', '2026-08-09', 2),
('CMD027', 'Camera delivery', 1600.00, 'delivered', '2026-08-15', 3),
('CMD028', 'Perfume delivery', 350.00, 'delivered', '2026-09-03', 4),
('CMD029', 'Desk delivery', 750.00, 'pending', '2026-09-12', 5),
('CMD030', 'Headphones delivery', 280.00, 'delivered', '2026-09-20', 6);



update deliveries
set amount = 110.00
where order_reference = "CMD001";

delete from deliveries
where order_reference = "CMD002";

select * from deliveries
where status = "pending";

select * from deliveries
where status = "delivered";

select * from deliveries
where amount > 500;

select * from deliveries
where delivery_date between "2026-01-05" and "2026-09-20";

select * from deliveries
where courier_id = 3;

select * from deliveries
where description like 'b%';

select * from deliveries
where description like "%y";

select * from deliveries
where description like "%headphones%";

select * from deliveries
order by amount asc;

select * from deliveries
order by amount desc limit 5;

select * from deliveries
order by delivery_date desc limit 10;

select sum(amount) from deliveries;

select sum(amount) from deliveries
where status = "delivered";

select sum(amount) from deliveries
where status = "pending";

select count(*) from deliveries;

select avg(amount) from deliveries;

select max(amount) from deliveries;

select min(amount) from deliveries;

select sum(amount) from deliveries
where status = "delivered"
group by month(delivery_date);

select count(*) from deliveries
where status = "delivered"
group by month(delivery_date);

#bonus

select deliveries.id, deliveries.order_reference, couriers.name from deliveries
inner join couriers on deliveries.courier_id = couriers.id;



select couriers.name, count(deliveries.id) from couriers
left join deliveries on couriers.id = deliveries.courier_id
group by couriers.id, couriers.name;

select couriers.name from couriers
left join deliveries d on couriers.id = d.courier_id
where d.id is null;


select couriers.name, sum(d.amount) from couriers
left join deliveries d on couriers.id = d.courier_id
group by (couriers.name);

select couriers.name, count(d.id) from couriers
left join deliveries d on couriers.id = d.courier_id
group by (couriers.name);

select couriers.name,sum(deliveries.amount) from deliveries
left join couriers on deliveries.courier_id = couriers.id
group by couriers.name
having sum(deliveries.amount) > 5000;

select sum(deliveries.amount), month(deliveries.delivery_date) from deliveries
group by month(delivery_date)
order by sum(deliveries.amount) desc
limit 1;

select * from deliveries
where amount > (
    select avg(amount) from deliveries
    );

select sum(amount), month(delivery_date) from deliveries
where month(delivery_date) in (1, 2)
group by month(delivery_date);

show databases;