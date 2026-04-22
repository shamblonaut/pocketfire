import { body, matchedData, validationResult } from "express-validator";

import {
  selectAll,
  selectRow,
  insertRow,
  updateRow,
  deleteRow,
} from "../db/queries.js";
import NotFoundError from "../errors/NotFoundError.js";

const validateCategory = [
  body("name")
    .trim()
    .notEmpty()
    .withMessage("Category name must not be empty")
    .isLength({ max: 255 })
    .withMessage("Category name must not exceed 255 characters"),
  body("description").trim().optional(),
  body("image_url").trim().isURL().withMessage("Image URL must be a valid URL"),
];

export const getAllCategories = async (req, res) => {
  res.status(200).json(await selectAll("categories"));
};

export const getCategory = async (req, res) => {
  const { id } = req.params;

  const category = await selectRow("categories", id);
  if (!category) {
    throw new NotFoundError("Category not found");
  }

  res.status(200).json(category);
};

export const postCategory = [
  validateCategory,
  async (req, res) => {
    const errors = validationResult(req);
    if (!errors.isEmpty()) {
      return res.status(400).json({ errors: errors.array() });
    }

    const { name, description, image_url } = matchedData(req);
    const { id } = await insertRow("categories", {
      name,
      description,
      image_url,
    });

    res.redirect(`/categories/${id}`);
  },
];

export const putCategory = [
  validateCategory,
  async (req, res) => {
    const errors = validationResult(req);
    if (!errors.isEmpty()) {
      return res.status(400).json({ errors: errors.array() });
    }

    const { id } = req.params;
    const { name, description, image_url } = matchedData(req);

    const updated = await updateRow("categories", id, {
      name,
      description,
      image_url,
    });
    if (!updated) {
      throw new NotFoundError("Category not found");
    }

    res.redirect(`/categories/${id}`);
  },
];

export async function deleteCategory(req, res) {
  const { id } = req.params;

  const deleted = await deleteRow("categories", id);
  if (!deleted) {
    throw new NotFoundError("Category not found");
  }

  res.redirect("/categories");
}
