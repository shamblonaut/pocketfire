# pocketfire

An Inventory Management Application for computer parts and peripherals

## Setup

> Ensure [pnpm](https://pnpm.io/installation) and [Node.js](https://nodejs.org/en/download) are installed.

Copy the `.env.example` file into a `.env` and fill in the details according to your Postgres database setup. Use `DATABASE_URL` if you have a connection string available.

> Change the admin password to something secure before deploying!

Run the following commands to get the application up and running (first three are only for initial setup):

```
pnpm install
pnpm migrate
pnpm seed
pnpm start
```
