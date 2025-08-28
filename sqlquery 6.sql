use depart;
create table publishers(
      publisher_id int identity(1,1) primary key,
      publisher_name varchar(100),
      publisher_location varchar(100)
);

create table authors(
      author_id int primary key,
      author_name varchar(100),
      publisher_id int,
      foreign key (publisher_id) references publishers(publisher_id)
);

create table books(
      book_id int primary key,
      book_title varchar(100),
      author_id int,
      publisher_id int,
      publish_year int,
      foreign key(author_id) references authors (author_id),
      foreign key (publisher_id) references publishers(publisher_id)
);

insert into publishers(publisher_name,publisher_location) values
('Penquin Random House', 'NewYork'),
('Harpercollns', 'London'),
('Macmilan', 'NewYork'),
('Oxford University Press', 'Oxford'),
('Simon & Schuster', 'NewYork');

INSERT INTO Authors (author_id,author_name, publisher_id) VALUES
(1, 'J.K Rowling', 1),
(2, 'George Orwell', 2),
(3, 'Stephen King', 3),
(4, 'Aquatha Christie',4),
(5, 'Dan Brown', 5),
(6, 'J.R.R Token', 1);

insert into books(book_id,book_title,author_id,publisher_id,publish_year) values
(1,'harry potter and the sorcerers stone',1,1,1997),
(2, '1984' , 2 , 2 , 1949),
(3,  'The Shining', 3, 3, 1977),
(4, 'Murder on the Orient Express', 4 , 4 , 1934),
(5, 'The Da Vinci Code', 5 , 5, 2003),
(6, 'The Hobbit', 6 , 1 , 1937);

select * from publishers;
select * from authors;
select * from books;