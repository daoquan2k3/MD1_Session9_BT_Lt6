create table ss9_lt6.products (
    product_id serial primary key ,
    name varchar(50),
    price numeric,
    category_id int
);

--1,2
create or replace procedure ss9_lt6.update_product_price(
    p_category_id int,
    p_increase_percent numeric
) language plpgsql
as $$
declare
    product_rec record;
    new_price numeric;
begin
    for product_rec in
        select product_id, price
        from ss9_lt6.products
        where category_id = p_category_id
    loop
        new_price := product_rec.price * (1 + p_increase_percent / 100);


        update ss9_lt6.products
        set price = new_price
        where product_id = product_rec.product_id;
    end loop;
    commit ;
end;
$$;

--3
CALL ss9_lt6.update_product_price(2, 15);