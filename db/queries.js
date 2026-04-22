import pool from "./pool.js";

export async function selectAll(table) {
  const { rows } = await pool.query(`SELECT * FROM ${table}`);
  return rows;
}

export async function selectRow(table, id) {
  const { rows } = await pool.query(`SELECT * FROM ${table} WHERE id = $1`, [
    id,
  ]);
  return rows[0] || null;
}

export async function insertRow(table, properties) {
  const keys = Object.keys(properties);
  await pool.query(
    "INSERT INTO " +
      table +
      "(" +
      keys.join(", ") +
      ") VALUES (" +
      keys.map((_, i) => `$${i + 1}`) +
      ")",
    Object.values(properties),
  );
}

export async function updateRow(table, id, properties) {
  const keys = Object.keys(properties);
  await pool.query(
    "UPDATE " +
      table +
      " SET " +
      keys.map((key, index) => `${key} = $${index + 1}`).join(", ") +
      " WHERE id = $" +
      (keys.length + 1),
    [...Object.values(properties), id],
  );
}

export async function deleteRow(table, id) {
  await pool.query(`DELETE FROM ${table} WHERE id = $1`, [id]);
}
