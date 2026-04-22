import { body, matchedData, validationResult } from "express-validator";

import {
  selectAll,
  selectRow,
  insertRow,
  updateRow,
  deleteRow,
} from "../db/queries.js";

const validateManufacturer = [
  body("name")
    .trim()
    .notEmpty()
    .withMessage("Manufacturer name must not be empty")
    .isLength({ max: 255 })
    .withMessage("Manufacturer name must not exceed 255 characters"),
  body("description").trim().optional(),
  body("image_url").trim().isURL().withMessage("Image URL must be a valid URL"),
];

export const getAllManufacturers = async (req, res) => {
  res.status(200).json(await selectAll("manufacturers"));
};

export const getManufacturer = async (req, res) => {
  const { id } = req.params;

  res.status(200).json(await selectRow("manufacturers", id));
};

export const postManufacturer = [
  validateManufacturer,
  async (req, res) => {
    const errors = validationResult(req);
    if (!errors.isEmpty()) {
      return res.status(400).json({ errors: errors.array() });
    }

    const { name, description, image_url } = matchedData(req);
    const id = await insertRow("manufacturers", {
      name,
      description,
      image_url,
    });

    res.redirect(`/manufacturers/${id}`);
  },
];

export const putManufacturer = [
  validateManufacturer,
  async (req, res) => {
    const errors = validationResult(req);
    if (!errors.isEmpty()) {
      return res.status(400).json({ errors: errors.array() });
    }

    const { id } = req.params;
    const { name, description, image_url } = matchedData(req);
    await updateRow("manufacturers", id, { name, description, image_url });

    res.redirect(`/manufacturers/${id}`);
  },
];

export async function deleteManufacturer(req, res) {
  const { id } = req.params;
  await deleteRow("manufacturers", id);

  res.redirect("/manufacturers");
}
