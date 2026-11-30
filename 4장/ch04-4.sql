SELECT cust_name,
       cust_main_phone_number,
       TRANSLATE(cust_main_phone_number, '0123456789', 'qwertyuiop') AS enc_phone_number
  FROM customers;
