-- periodic_table.sql
-- Database schema and data for the freeCodeCamp periodic table project

BEGIN;

DROP TABLE IF EXISTS properties;
DROP TABLE IF EXISTS types;
DROP TABLE IF EXISTS elements;

CREATE TABLE elements (
  atomic_number INT PRIMARY KEY,
  symbol VARCHAR(2) UNIQUE NOT NULL,
  name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE types (
  type_id SERIAL PRIMARY KEY,
  type VARCHAR(30) UNIQUE NOT NULL
);

CREATE TABLE properties (
  atomic_number INT PRIMARY KEY REFERENCES elements(atomic_number),
  atomic_mass DECIMAL NOT NULL,
  melting_point_celsius DECIMAL NOT NULL,
  boiling_point_celsius DECIMAL NOT NULL,
  type_id INT NOT NULL REFERENCES types(type_id)
);

INSERT INTO elements (atomic_number, symbol, name) VALUES
  (1, 'H', 'Hydrogen'),
  (2, 'He', 'Helium'),
  (3, 'Li', 'Lithium'),
  (4, 'Be', 'Beryllium'),
  (5, 'B', 'Boron'),
  (6, 'C', 'Carbon'),
  (7, 'N', 'Nitrogen'),
  (8, 'O', 'Oxygen'),
  (9, 'F', 'Fluorine'),
  (10, 'Ne', 'Neon');

INSERT INTO types (type) VALUES
  ('metal'),
  ('nonmetal'),
  ('metalloid');

INSERT INTO properties (atomic_number, atomic_mass, melting_point_celsius, boiling_point_celsius, type_id) VALUES
  (1, 1.008, -259.1, -252.9, 2),
  (2, 4.0026, -272.2, -268.9, 2),
  (3, 6.94, 180.5, 1342, 1),
  (4, 9.0122, 1278, 2970, 1),
  (5, 10.81, 2075, 4000, 3),
  (6, 12.011, 3550, 4827, 2),
  (7, 14.007, -210, -195.8, 2),
  (8, 15.999, -218.8, -183, 2),
  (9, 18.998, -220, -188.1, 2),
  (10, 20.18, -248.6, -246.1, 2);

DELETE FROM properties WHERE atomic_number = 1000;
DELETE FROM elements WHERE atomic_number = 1000;

COMMIT;
