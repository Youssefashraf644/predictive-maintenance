DROP TABLE IF EXISTS fact_sensor_readings;
DROP TABLE IF EXISTS dim_product_type;

-- Dimension: product quality type (L / M / H)
CREATE TABLE dim_product_type (
    type_key SERIAL PRIMARY KEY,
    type_code CHAR(1) NOT NULL UNIQUE,
    type_description VARCHAR(50)
);

-- Fact: sensor readings
CREATE TABLE fact_sensor_readings (
    reading_key SERIAL PRIMARY KEY,
    type_key INT REFERENCES dim_product_type(type_key),
    air_temperature FLOAT,
    process_temperature FLOAT,
    rotational_speed INT,
    torque FLOAT,
    tool_wear INT,
    machine_failure INT 
);

-- Seed the dimension
INSERT INTO dim_product_type (type_code, type_description) VALUES
    ('L', 'Low quality variant'),
    ('M', 'Medium quality variant'),
    ('H', 'High quality variant');
