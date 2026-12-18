# Football Ticket Booking System

Database design and SQL queries for the Football Ticket Booking System assignment.

## Files

- `QUERY.sql` - PostgreSQL table creation, constraints, sample data, and queries 1 to 7
- `erd.drawio` - Crow's Foot ERD (open with [app.diagrams.net](https://app.diagrams.net))

## Tables

- `Users` (`user_id` PK, `email` unique, `role` check, nullable `phone_number`)
- `Matches` (`match_id` PK, `base_ticket_price >= 0`, `match_status` check)
- `Bookings` (`booking_id` PK, `user_id` FK, `match_id` FK, `total_cost >= 0`, nullable `seat_number` and `payment_status`)

## Submission Links

- ERD (Public): [View ERD on Draw.io](https://viewer.diagrams.net/?edit=_blank&layers=1&nav=1&title=erd.drawio#Uhttps%3A%2F%2Fraw.githubusercontent.com%2Femranhossen-dev%2FTicketing-System%2Fmain%2Ferd.drawio)
- GitHub Repository: [emranhossen-dev/Ticketing-System](https://github.com/emranhossen-dev/Ticketing-System)
