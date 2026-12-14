create database delivery_service
use delivery_service
create table couriers(
    id int auto_increment primary key,
    name varchar(100) unique not null,
    phone varchar(20) not null,
    vehicle_type enum('motorcycle', 'car') not null,
    description text
)