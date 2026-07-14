import { body, matchedData, validationResult } from "express-validator";

import {
  selectRow,
  insertRow,
  updateRow,
  deleteRow,
  searchRows,
  queryDB,
  selectAll,
} from "../db/queries.js";
import NotFoundError from "../errors/NotFoundError.js";
import validatePassword from "../middleware/validatePassword.js";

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
  const { q: query } = req.query;

  res.render("categories", {
    query,
    categories: await searchRows("categories", query),
  });
};

export const getCategory = async (req, res) => {
  const { id } = req.params;

  const category = await selectRow("categories", id);
  if (!category) {
    throw new NotFoundError("Category not found");
  }

  const {
    q: query,
    manufacturer,
    min_price: minPrice,
    max_price: maxPrice,
    min_inventory: minInventory,
    max_inventory: maxInventory,
  } = req.query;

  const allManufacturers = await selectAll("manufacturers");
  const selectedManufacturers = Array.isArray(manufacturer)
    ? manufacturer
    : manufacturer
      ? [manufacturer]
      : null;

  const filteredProducts = await queryDB(
    `
    SELECT
      products.id,
      products.name,
      products.image_url,
      products.price,
      products.inventory,
      manufacturers.name AS manufacturer_name
    FROM products
    JOIN manufacturers ON products.manufacturer_id = manufacturers.id
    WHERE products.name ILIKE '%' || COALESCE($1, '') || '%'
    AND products.category_id = $2
    AND products.manufacturer_id = ANY($3)
    AND price >= $4 AND price <= $5
    AND inventory >= $6 AND inventory <= $7
    `,
    [
      query,
      id,
      selectedManufacturers ?? allManufacturers.map(({ id }) => id),
      minPrice || 0,
      maxPrice || 10000,
      minInventory || 0,
      maxInventory || 10000,
    ],
  );

  res.render("category", {
    query,
    category: await selectRow("categories", id),
    manufacturers: Object.fromEntries(
      allManufacturers.map((row) => [row.id, row]),
    ),
    products: filteredProducts,
    selectedManufacturers,
    priceRange: {
      min: minPrice,
      max: maxPrice,
    },
    inventoryRange: {
      min: minInventory,
      max: maxInventory,
    },
  });
};

export const getAddCategory = async (req, res) => {
  res.render("addCategory");
};

export const getEditCategory = async (req, res) => {
  const { id } = req.params;

  const category = await selectRow("categories", id);
  if (!category) {
    throw new NotFoundError("Category not found");
  }

  res.render("editCategory", { category });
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
  validatePassword,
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

    res.sendStatus(200);
  },
];

export const deleteCategory = [
  validatePassword,
  async (req, res) => {
    const { id } = req.params;

    const deleted = await deleteRow("categories", id);
    if (!deleted) {
      throw new NotFoundError("Category not found");
    }

    res.sendStatus(200);
  },
];
