import {
  selectAll,
  selectRow,
  insertRow,
  updateRow,
  deleteRow,
} from "../db/queries.js";

export async function getAllManufacturers(req, res) {
  res.status(200).json(await selectAll("manufacturers"));
}

export async function getManufacturer(req, res) {
  const { id } = req.params;

  res.status(200).json(await selectRow("manufacturers", id));
}

export async function postManufacturer(req, res) {
  const { name, description, image_url } = req.body;
  res
    .status(200)
    .json(await insertRow("manufacturers", { name, description, image_url }));
}

export async function putManufacturer(req, res) {
  const { id } = req.params;
  const { name, description, image_url } = req.body;

  res
    .status(200)
    .json(
      await updateRow("manufacturers", id, { name, description, image_url }),
    );
}

export async function deleteManufacturer(req, res) {
  const { id } = req.params;
  res.status(200).json(await deleteRow("manufacturers", id));
}
