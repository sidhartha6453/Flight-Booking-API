# Flight Booking API

A backend project designed to simulate an airline flight booking system. The project is being developed incrementally while learning Java, Spring Boot, MySQL and REST API development.

The goal is to build a functional backend application that handles flight information, passenger records and booking operations while applying proper database design principles.

## Current Features

- Airport management
- Flight records with departure and arrival information
- Passenger records
- Flight booking records
- Relational database design with primary and foreign keys
- Database constraints (`NOT NULL`, `UNIQUE`, `CHECK`)
- Generated columns for managing active bookings
- Composite unique indexes to prevent duplicate active bookings
- Automatic booking timestamp using `DEFAULT CURRENT_TIMESTAMP`
- Sample data insertion
- SQL JOIN queries for retrieving related information
- ER diagram representing database entities and relationships

## Tech Stack

- **Database:** MySQL 8
- **Database Tool:** MySQL Workbench
- **ER Diagram:** dbdiagram.io
- **Backend:** Java 17+ (planned)
- **Framework:** Spring Boot (planned)
- **API Testing:** Postman (planned)

## Database Structure

The current database consists of four tables:

| Table | Purpose |
|---|---|
| `airports` | Stores airport information, including airport codes and cities. |
| `flights` | Stores flight details, departure and arrival airports, timings and capacity. |
| `passengers` | Stores passenger information. |
| `bookings` | Stores passenger flight bookings, booking status and timestamps. |

### Database Relationships

- One airport can be associated with multiple departing flights.
- One airport can be associated with multiple arriving flights.
- One passenger can have multiple bookings.
- One flight can have multiple bookings.

The `bookings` table connects passengers and flights through foreign keys.

## Database Design Concepts Implemented

- Primary keys and foreign keys
- One-to-many relationships
- Referential integrity
- CHECK constraints
- Composite UNIQUE constraints
- Generated columns
- Default values
- ER diagram design

## Project Architecture (Planned)

```text
Postman
   |
Controller
   |
Service
   |
Repository
   |
MySQL Database
```

## Project Progress

- [x] Database creation
- [x] Airport table
- [x] Flight table
- [x] Passenger table
- [x] Booking table
- [x] Primary and foreign key constraints
- [x] Additional database constraints
- [x] Generated column implementation
- [x] Composite unique index
- [x] Sample data insertion
- [x] SQL JOIN practice
- [x] Initial ER diagram
- [ ] Indexing and query optimization
- [ ] Core Java implementation
- [ ] Maven setup
- [ ] Spring Boot integration
- [ ] REST API development
- [ ] MySQL integration with Spring Data JPA
- [ ] API testing using Postman
- [ ] Complete flight booking workflow

## Learning Goals

Build a functional flight booking backend while developing practical skills in:

- Relational database design and SQL
- Core Java and Object-Oriented Programming
- Spring Boot and REST API development
- Database integration using Spring Data JPA
- Backend application architecture
- API testing and debugging

This project is being built step by step, with an emphasis on understanding the concepts and implementing features independently.
