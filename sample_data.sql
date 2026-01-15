create table customers (
    customer_id serial primary key,
    full_name varchar(100) not null,
    email varchar(100) unique not null,
    phone varchar(20),
    city varchar(50),
    join_date date not null
);

create table products (
    product_id serial primary key,
    product_name varchar(100) not null,
    category varchar(50) not null,
    price decimal(10, 2) not null,
    stock_quantity integer not null
);

create table orders (
    order_id serial primary key,
    customer_id integer references customers(customer_id),
    order_date date not null,
    total_amount decimal(10, 2) not null,
    status varchar(20) not null
);


create table order_detail (
    order_item_id serial primary key,
    order_id integer references orders(order_id),
    product_id integer references products(product_id),
    quantity integer not null,
    subunit_price decimal(10, 2) not null
);
