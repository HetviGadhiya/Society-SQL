import random
random.seed(42)

sql_file = open("society_seed.sql", "w")

sql_file.write("CREATE DATABASE IF NOT EXISTS society_db;\n")
sql_file.write("USE society_db;\n\n")

sql_file.write("""
DROP TABLE IF EXISTS meter_readings;
DROP TABLE IF EXISTS flats;

CREATE TABLE flats (
    flat_id INT PRIMARY KEY,
    tower CHAR(1),
    bhk INT
);

CREATE TABLE meter_readings (
    reading_id INT PRIMARY KEY,
    flat_id INT,
    reading_month DATE,
    units_kwh INT,
    bill_inr DECIMAL(10,2),
    FOREIGN KEY (flat_id) REFERENCES flats(flat_id)
);

""")

# Store BHK of every flat
bhk_list = {}

# Insert 50 flats
for flat_id in range(1, 51):

    tower = random.choice(["A", "B", "C", "D"])
    bhk = random.randint(1, 3)

    bhk_list[flat_id] = bhk

    sql_file.write(
        f"INSERT INTO flats VALUES ({flat_id}, '{tower}', {bhk});\n"
    )

# Insert 600 meter readings
reading_id = 1

for flat_id in range(1, 51):

    bhk = bhk_list[flat_id]

    for month in range(1, 13):

        units = random.randint(40, 200) * bhk

        bill = units * 7.5

        sql_file.write(
            f"INSERT INTO meter_readings VALUES "
            f"({reading_id}, {flat_id}, "
            f"'2025-{month:02d}-01', {units}, {bill:.2f});\n"
        )

        reading_id += 1

sql_file.close()

print("Society SQL file created successfully!")