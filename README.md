# Room chat

An Express and Socket.IO chat app with direct messages, group rooms, file sharing and read receipts. PostgreSQL stores user accounts and conversation history.

## Run locally

Install Node.js and PostgreSQL. With a local PostgreSQL role that can create databases, run the following from the project root.

```sh
npm ci
export PGDATABASE=room_chat
createdb "$PGDATABASE"
psql -v ON_ERROR_STOP=1 -d "$PGDATABASE" -f schema.sql
npm start
```

Create the database and tables only on the first run. For later sessions, set `PGDATABASE` and run `npm start`. The server uses the standard PostgreSQL connection variables, including `PGHOST`, `PGPORT`, `PGUSER` and `PGPASSWORD`.

Open [registration](http://localhost:5000/registration.html) in two browser profiles to create test accounts, then [sign in](http://localhost:5000) to try a conversation. Use test data for local development.
