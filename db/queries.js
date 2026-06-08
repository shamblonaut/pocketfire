import pool from "./pool.js";

export async function queryDB(...params) {
  const { rows } = await pool.query(...params);
  return rows;
}

export async function selectAll(table) {
  const { rows } = await pool.query(`SELECT * FROM ${table}`);
  return rows;
}

export async function selectSlice(table, limit, start = 0) {
  const { rows } = await pool.query(
    `SELECT * FROM ${table} ORDER BY id LIMIT ${limit} OFFSET ${start}`,
  );
  return rows;
}

export async function searchRows(table, query = "") {
  const { rows } = await pool.query(
    `SELECT * FROM ${table} WHERE name ILIKE '%' || $1 || '%'`,
    [query],
  );
  return rows;
}

export async function selectRow(table, id) {
  const { rows } = await pool.query(`SELECT * FROM ${table} WHERE id = $1`, [
    id,
  ]);
  return rows[0];
}

export async function insertRow(table, properties) {
  const keys = Object.keys(properties);
  const { rows } = await pool.query(
    "INSERT INTO " +
      table +
      "(" +
      keys.join(", ") +
      ") VALUES (" +
      keys.map((_, i) => `$${i + 1}`) +
      ") RETURNING *",
    Object.values(properties),
  );

  return rows[0];
}

export async function updateRow(table, id, properties) {
  const keys = Object.keys(properties);
  const { rows } = await pool.query(
    "UPDATE " +
      table +
      " SET " +
      keys.map((key, index) => `${key} = $${index + 1}`).join(", ") +
      " WHERE id = $" +
      (keys.length + 1) +
      " RETURNING *",
    [...Object.values(properties), id],
  );

  return rows[0];
}

export async function deleteRow(table, id) {
  const { rows } = await pool.query(
    `DELETE FROM ${table} WHERE id = $1 RETURNING *`,
    [id],
  );

  return rows[0];
}
