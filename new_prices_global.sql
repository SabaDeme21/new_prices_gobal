use glob;
create view new_prices as (
SELECT 
    a.id,
    c.total_price,
    b.car_price,
    ((((((((((((b.location_price + b.port_price) + b.destination_price) + b.fuel_price) + b.shipping_price) + b.off_site_price) + b.code_price) + b.company_price) 
    + IF(b.other_price IN (5555, 8888, 2222, 4444, 3333, 7777), 0, b.other_price)) 
    + b.doc_price) + b.fee_price) + b.manager_price) + b.recipient_price) + b.cuts_price AS transportation_price,
    b.storage_price AS storage,
    b.fee_price,
    b.hide_fee_price AS hide_price,
    b.hide_car_price AS hide_car,
    b.hide_transportation_price AS hide_transportation, 
    (b.insurance_from_usa + b.insurance_from_auction + b.insurance_engine_gearbox) AS insurance,
    IFNULL(d.financed, 0) AS financed_amount,
    if(b.financing_car_price = 2222, 0, b.financing_car_price) AS total_interest,
    ROUND(IFNULL(e.withdrawal_finance_amount, 0), 0) AS withdrawal_amount,
    if(b.financing_withdrawal_price = 777, 0, b.financing_withdrawal_price) AS withdrawal_interest,
    b.additional_price
FROM cars AS a
LEFT JOIN car_prices AS b ON a.id = b.car_id
LEFT JOIN car_price_statuses AS c ON a.id = c.car_id
LEFT JOIN financed_cars AS d ON a.id = d.car_id
LEFT JOIN withdrawal_finance AS e ON a.id = e.car_id
);
