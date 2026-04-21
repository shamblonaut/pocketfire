import {
  selectAll,
  selectRow,
  insertRow,
  updateRow,
  deleteRow,
} from "../db/queries.js";

export async function getAllCategories(req, res) {
  res.status(200).json(await selectAll("categories"));
}

export async function getCategory(req, res) {
  const { id } = req.params;

  res.status(200).json(await selectRow("categories", id));
}

export async function postCategory(req, res) {
  const { name, description, image_url } = req.body;
  res
    .status(200)
    .json(await insertRow("categories", { name, description, image_url }));
}

export async function putCategory(req, res) {
  const { id } = req.params;
  const { name, description, image_url } = req.body;

  res
    .status(200)
    .json(await updateRow("categories", id, { name, description, image_url }));
}

export async function deleteCategory(req, res) {
  const { id } = req.params;
  res.status(200).json(await deleteRow("categories", id));
}
