create table deliveries(
    id int auto_increment primary key,
    order_reference varchar(50) not null,
    description text not null,
    amount decimal(10,2) not null check ( amount > 0 ),
    status enum('pending', 'delivered') not null,
    delivery_date date not null,
    courier_id int not null,

    foreign key (courier_id) references couriers(id)
)