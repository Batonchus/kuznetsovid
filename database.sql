create database conferences;
use conferences;

create table users (
user_id int auto_increment primary key,
user_fio varchar(150) not null,
user_bd date,
email varchar(100),
phone varchar(15)
);

create table rooms_type (
room_type_id int auto_increment primary key,
room_type_name varchar(50) unique not null
);

create table rooms(
room_id int auto_increment primary key,
room_type_id int not null,
people_count int,
foreign key (room_type_id) references rooms_type(room_type_id)
);

create table payments (
payment_id int auto_increment primary key,
user_id int,
payment_method enum ("Наличные", "Безналичные"),
foreign key (user_id) references users(user_id)
);

create table requests (
request_id int auto_increment primary key,
id_user int not null,
id_room int not null,
id_payment int not null,
stat_us enum("Подтверждено", "Отклонено"),
created_at datetime,
ended_at datetime,
foreign key (id_user) references users(user_id),
foreign key (id_room) references rooms(room_id),
foreign key (id_payment) references payments(payment_id)
);

insert into users(user_id, user_fio, user_bd, email, phone) values
(1, 'Петров Петр Петрович', '1992-05-14', 'petrov@mail.ru', '+79001112233'),
(2, 'Сидорова Анна Ивановна', '1988-09-23', '', ''),
(3, 'Кузнецов Дмитрий Олегович', '1979-11-30', 'kuznetsov@mail.ru', '');

select * from users;

insert into rooms_type(room_type_id, room_type_name) values
(9, 'Конференц-зал'),
(8, 'Переговорная'),
(7, 'Актовый зал');

select * from rooms_type;

insert into rooms(room_id, room_type_id, people_count) values
(10, 9, 15),
(11, 8, 6),
(12, 7, 40);

select * from rooms;

insert into payments(payment_id, user_id, payment_method) values
(50, 1, 'Безналичные'),
(51, 2, 'Наличные'),
(52, 3, 'Безналичные');

select * from payments;

insert into requests(request_id, id_user, id_room, id_payment, stat_us, created_at, ended_at) values
(20, 1, 10, 50, 'Подтверждено', '2022-04-10', '2022-04-12'),
(21, 2, 11, 51, 'Отклонено', '2023-08-15', '2023-08-16'),
(22, 3, 12, 52, 'Подтверждено', '2024-02-01', '2024-02-05');

select * from requests;

-- 1. Вывести всех пользователей из таблицы users.
select * from users;

-- 2. Вывести ФИО и телефон пользователей, у которых телефон не указан.
select user_fio, phone from users
where phone = '';

-- 3. Вывести названия всех типов помещений в обратном алфавитном порядке.
select room_type_name from rooms_type
order by room_type_name desc;

-- 4. Вывести два помещения с наименьшим количеством людей.
select * from rooms
order by people_count asc limit 2;

-- 5. Вывести ФИО и дату рождения пользователей, родившихся до 1985 года, отсортировав по дате рождения.
select user_fio, user_bd from users
where year(user_bd) < 1985
order by user_bd;

-- 6. Вывести название типа помещения и суммарное количество людей во всех помещениях этого типа.
select room_type_name, sum(people_count) from rooms_type
join rooms on rooms.room_type_id = rooms_type.room_type_id
group by room_type_name;

-- 7. Вывести номер заявки, ФИО пользователя, способ оплаты и статус заявки.
select request_id, user_fio, payment_method, stat_us from requests
join users on id_user = user_id
join payments on id_payment = payment_id;

-- 8. Вывести способ оплаты и количество платежей с каждым способом оплаты.
select payment_method, count(*) from payments
group by payment_method;

-- 9. Вывести ФИО пользователя и тип помещения для пользователей, у которых есть заявка в таблице requests.
select user_fio, room_type_name from users
join requests on requests.id_user = users.user_id
join rooms on id_room = room_id
join rooms_type on rooms.room_type_id = rooms_type.room_type_id;

-- 10. Вывести ФИО пользователя (у которого отклонённый статус заявки), общее количество его заявок, количество отклонённых заявок, дату первой и дату последней заявки, отсортировав по общему количеству заявок по убыванию.
select user_fio, count(request_id), count(stat_us), min(created_at), max(created_at) from users
join requests on user_id = id_user
where stat_us = 'Отклонено'
group by user_fio
order by count(request_id) desc;