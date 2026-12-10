
# Football Club Database

A relational database project developed as part of my Computer Science studies at the Polish-Japanese Academy of Information Technology (PJAIT) in Warsaw in June 2023.

I chose football as the subject of this project because of my personal interest in the sport. The database brings together football clubs, players, transfers, owners, fans and leagues within a single relational structure.

## Database Design

The database consists of 11 tables connected through 13 foreign key constraints. The database schema was designed using Vertabelo.

![Database Schema](database-schema.png)

## Features

- Football club and player records
- Player transfer history
- Club ownership and budgets
- Fan and season ticket information
- League rules and match records
- SQL queries for retrieving and analysing data
- PL/SQL triggers for data validation and insert operations

## Technologies

- Oracle SQL
- PL/SQL
- Vertabelo

## Project Files

| File | Description |
| --- | --- |
| project.sql | Database schema, constraints and sample data |
| console.sql | Six SQL queries and four PL/SQL trigger definitions |
| database-schema.png | Entity relationship diagram |

## Getting Started

1. Open an Oracle database environment.
2. Execute project.sql to create and populate the database.
3. Use console.sql to explore the queries and triggers.

## Project Notes

The project contains sample data for educational purposes. Financial figures, transfers and other records do not necessarily represent real information.

The last two triggers use DBMS_OUTPUT. Their output was not confirmed during the original project.

## Author

Ali Cagan Sanli

Computer Science student at PJAIT, Warsaw, Poland.

GitHub: https://github.com/cagansanli33
