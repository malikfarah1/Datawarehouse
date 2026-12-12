CREATE TABLE IF NOT EXISTS dim_date (
 date_key INT PRIMARY KEY, full_date DATE NOT NULL UNIQUE, year INT NOT NULL,
 quarter INT NOT NULL, month INT NOT NULL, month_name VARCHAR(20), day INT NOT NULL,
 day_name VARCHAR(20), is_weekend BOOLEAN NOT NULL
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS dim_location (
 location_key INT PRIMARY KEY, city_id INT NOT NULL, city VARCHAR(100),
 district VARCHAR(100), country VARCHAR(100), UNIQUE(city_id,district)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS dim_customer (
 customer_key INT PRIMARY KEY, customer_id INT NOT NULL UNIQUE,
 full_name VARCHAR(100), email VARCHAR(100), active BOOLEAN, create_date DATETIME
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS dim_store (
 store_key INT PRIMARY KEY, store_id INT NOT NULL UNIQUE,
 manager_name VARCHAR(100), address VARCHAR(255)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS dim_staff (
 staff_key INT PRIMARY KEY, staff_id INT NOT NULL UNIQUE,
 full_name VARCHAR(100), email VARCHAR(100), active BOOLEAN, store_id INT
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS dim_film (
 film_key INT PRIMARY KEY, film_id INT NOT NULL UNIQUE, title VARCHAR(255),
 description TEXT, release_year INT, rental_duration INT, category_name VARCHAR(50),
 rating VARCHAR(10), rental_rate DECIMAL(5,2), length INT, language VARCHAR(50)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS fact_rental (
 rental_fact_key INT PRIMARY KEY, rental_id INT NOT NULL UNIQUE,
 customer_key INT NOT NULL, film_key INT NOT NULL, store_key INT NOT NULL,
 staff_key INT NOT NULL, location_key INT NOT NULL, rental_date_key INT NOT NULL,
 return_date_key INT NULL, rental_count INT NOT NULL, rental_duration INT, late_return_days INT,
 FOREIGN KEY (customer_key) REFERENCES dim_customer(customer_key),
 FOREIGN KEY (film_key) REFERENCES dim_film(film_key),
 FOREIGN KEY (store_key) REFERENCES dim_store(store_key),
 FOREIGN KEY (staff_key) REFERENCES dim_staff(staff_key),
 FOREIGN KEY (location_key) REFERENCES dim_location(location_key),
 FOREIGN KEY (rental_date_key) REFERENCES dim_date(date_key),
 FOREIGN KEY (return_date_key) REFERENCES dim_date(date_key)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS fact_payment (
 payment_fact_key INT PRIMARY KEY, payment_id INT NOT NULL UNIQUE,
 customer_key INT NOT NULL, staff_key INT NOT NULL, store_key INT NOT NULL,
 film_key INT NULL, location_key INT NOT NULL, payment_date_key INT NOT NULL,
 payment_amount DECIMAL(10,2) NOT NULL, payment_count INT NOT NULL,
 FOREIGN KEY (customer_key) REFERENCES dim_customer(customer_key),
 FOREIGN KEY (film_key) REFERENCES dim_film(film_key),
 FOREIGN KEY (store_key) REFERENCES dim_store(store_key),
 FOREIGN KEY (staff_key) REFERENCES dim_staff(staff_key),
 FOREIGN KEY (location_key) REFERENCES dim_location(location_key),
 FOREIGN KEY (payment_date_key) REFERENCES dim_date(date_key)
) ENGINE=InnoDB;
