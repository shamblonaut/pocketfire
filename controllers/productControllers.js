import { body, matchedData, validationResult } from "express-validator";

import {
  selectAll,
  selectRow,
  insertRow,
  updateRow,
  deleteRow,
} from "../db/queries.js";
import NotFoundError from "../errors/NotFoundError.js";

const validateProduct = [
  body("name")
    .trim()
    .notEmpty()
    .withMessage("Product name must not be empty")
    .isLength({ max: 255 })
    .withMessage("Product name must not exceed 255 characters"),
  body("description").trim().optional(),
  body("image_url").trim().isURL().withMessage("Image URL must be a valid URL"),
  body("price").trim().isDecimal().withMessage("Price must be a decimal value"),
  body("inventory")
    .trim()
    .isInt()
    .withMessage("Inventory must be an integer value"),
  body("category_id")
    .trim()
    .isInt({ min: 1 })
    .withMessage("Category ID must be a positive integer"),
  body("manufacturer_id")
    .trim()
    .isInt({ min: 1 })
    .withMessage("Manufacturer ID must be a positive integer"),
];

export const getAllProducts = async (req, res) => {
  res.status(200).json(await selectAll("products"));
};

export const getProduct = async (req, res) => {
  const { id } = req.params;

  const product = await selectRow("products", id);
  if (!product) {
    throw new NotFoundError("Product not found");
  }

  res.status(200).json(product);
};

export const postProduct = [
  validateProduct,
  async (req, res) => {
    const errors = validationResult(req);
    if (!errors.isEmpty()) {
      return res.status(400).json({ errors: errors.array() });
    }

    const {
      name,
      description,
      image_url,
      price,
      inventory,
      category_id,
      manufacturer_id,
    } = matchedData(req);
    const id = await insertRow("products", {
      name,
      description,
      image_url,
      price,
      inventory,
      category_id,
      manufacturer_id,
    });

    res.redirect(`/products/${id}`);
  },
];

export const putProduct = [
  validateProduct,
  async (req, res) => {
    const errors = validationResult(req);
    if (!errors.isEmpty()) {
      return res.status(400).json({ errors: errors.array() });
    }

    const { id } = req.params;
    const {
      name,
      description,
      image_url,
      price,
      inventory,
      category_id,
      manufacturer_id,
    } = matchedData(req);

    const updated = await updateRow("products", id, {
      name,
      description,
      image_url,
      price,
      inventory,
      category_id,
      manufacturer_id,
    });
    if (!updated) {
      throw new NotFoundError("Product not found");
    }

    res.redirect(`/products/${id}`);
  },
];

export async function deleteProduct(req, res) {
  const { id } = req.params;

  const deleted = await deleteRow("products", id);
  if (!deleted) {
    throw new NotFoundError("Product not found");
  }

  res.redirect("/products");
}
