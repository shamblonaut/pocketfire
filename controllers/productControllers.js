import {
  selectAll,
  selectRow,
  insertRow,
  updateRow,
  deleteRow,
} from "../db/queries.js";

export async function getAllProducts(req, res) {
  res.status(200).json(await selectAll("products"));
}

export async function getProduct(req, res) {
  const { id } = req.params;

  res.status(200).json(await selectRow("products", id));
}

export async function postProduct(req, res) {
  const {
    name,
    description,
    image_url,
    price,
    inventory,
    category_id,
    manufacturer_id,
  } = req.body;
  res.status(200).json(
    await insertRow("products", {
      name,
      description,
      image_url,
      price,
      inventory,
      category_id,
      manufacturer_id,
    }),
  );
}

export async function putProduct(req, res) {
  const { id } = req.params;
  const {
    name,
    description,
    image_url,
    price,
    inventory,
    category_id,
    manufacturer_id,
  } = req.body;

  res.status(200).json(
    await updateRow("products", id, {
      name,
      description,
      image_url,
      price,
      inventory,
      category_id,
      manufacturer_id,
    }),
  );
}

export async function deleteProduct(req, res) {
  const { id } = req.params;
  res.status(200).json(await deleteRow("products", id));
}
