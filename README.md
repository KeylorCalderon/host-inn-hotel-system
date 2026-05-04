# Host-Inn — Hotel Reservation System

A full-stack hotel reservation system built with **Node.js, Express, MySQL, and Handlebars**, featuring role-based access control, reservation workflows, and a database-driven business logic architecture using stored procedures.
It was made as an academic project (2022) and later revisited for documentation and portfolio purposes.

---

## Overview

Host-Inn is a web-based hotel management system that allows users to:

- Search and view hotels
- Make room reservations
- Manage client accounts
- Process bookings with credit card information
- Handle administrative operations (hotels, rooms, users, reservations)

The system implements **business logic directly in MySQL using stored procedures**, reducing backend complexity and ensuring centralized data integrity.

---

## Key Features

### Authentication & Roles

- Login system for:
  - Clients
  - Administrators
- Role-based access control
- Secure credential validation

---

### Hotel Management

- Create, update, and delete hotels
- Manage hotel information and availability
- Assign rooms to hotels

---

### Room & Reservation System

- Room availability tracking
- Reservation creation and cancellation
- Future reservation queries
- Reservation validation handled at database level

---

### Payment Simulation

- Credit card registration
- Reservation linked to payment method
- Stored validation logic in database layer

---

### Database-Centric Architecture

- Extensive use of **MySQL stored procedures**
- Business logic executed at database level:
  - Authentication
  - Reservations
  - CRUD operations
  - Validation rules

---

## Tech Stack

**Frontend**

- HTML / CSS
- Handlebars.js (server-side rendering)

**Backend**

- Node.js
- Express.js

**Database**

- MySQL
- Stored Procedures (core business logic)

---

## Project Structure

Base de datos/ # SQL scripts & stored procedures

Sistema-Web/
│
├── src/
│ ├── database.js # DB connection pool
│ ├── index.js # App entry point
│ ├── keys.js # DB credentials
│ │
│ ├── routes/ # Express routes
│ ├── lib/ # Helpers (Handlebars config)
│ ├── public/ # Static assets (CSS, images)
│ └── views/ # Handlebars templates
│
└── package.json

---

## Database Design (Highlight)

This project heavily relies on MySQL stored procedures for core operations:

### Examples:

- User authentication (`LoginCliente`, `LoginAdministrador`)
- Reservation handling (`RegistroReservacion`)
- Hotel and room management (`RegistrarHotel`, `IngresarHabitacion`)
- Data queries optimized via procedures

👉 This approach centralizes business rules in the database layer, ensuring consistency and reducing backend complexity.

---

## Setup Instructions

1.  Clone repository

```bash
git clone https://github.com/your-username/host-inn.git
cd Sistema-Web
```

2.  Install dependencies

npm install

3.  Configure database

Create MySQL database
Import SQL scripts from:
Base de datos/Script Base de datos.sql
Update credentials in:
src/keys.js

4.  Run application

node src/index.js

Server will run at:

http://localhost:3000

---

## Screenshots

> Add screenshots of key flows:

### Home Page

<img src="screenshots/Image1.png" width="500">

### Login System

<img src="screenshots/Image2.png" width="500">

### Register

<img src="screenshots/Image4.png" width="500">

### Payment Method

<img src="screenshots/Image3.png" width="500">

### Hotel Page

<img src="screenshots/Image5.png" width="500">

---

## What Makes This Project Stand Out

- Full-stack architecture with real authentication system
- Role-based access control (client/admin)
- Complex SQL logic using stored procedures
- End-to-end reservation workflow
- Real-world system design (hotel booking domain)

---

## Authors

Keylor Calderón and Jhonny Picado Vega

---

## License

This project was originally developed as an academic project and is shared for portfolio purposes.
