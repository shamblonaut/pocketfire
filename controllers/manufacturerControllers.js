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
  const { q: query } = req.query;

  res.render("manufacturers", {
    query,
    manufacturers: await searchRows("manufacturers", query),
  });
};

export const getManufacturer = async (req, res) => {
  const { id } = req.params;

  const manufacturer = await selectRow("manufacturers", id);
  if (!manufacturer) {
    throw new NotFoundError("Manufacturer not found");
  }

  const {
    q: query,
    category,
    min_price: minPrice,
    max_price: maxPrice,
    min_inventory: minInventory,
    max_inventory: maxInventory,
  } = req.query;

  const allCategories = await selectAll("categories");
  const selectedCategories = Array.isArray(category)
    ? category
    : category
      ? [category]
      : null;

  const filteredProducts = await queryDB(
    `
    SELECT * FROM products
    WHERE products.name ILIKE '%' || COALESCE($1, '') || '%'
    AND products.category_id = ANY($2)
    AND products.manufacturer_id = $3
    AND price >= $4 AND price <= $5
    AND inventory >= $6 AND inventory <= $7
    `,
    [
      query,
      selectedCategories ?? allCategories.map(({ id }) => id),
      id,
      minPrice || 0,
      maxPrice || 10000,
      minInventory || 0,
      maxInventory || 10000,
    ],
  );

  const productsByCategories = {};
  for (const product of filteredProducts) {
    (productsByCategories[product.category_id] ??= []).push(product);
  }

  res.render("manufacturer", {
    query,
    manufacturer: await selectRow("manufacturers", id),
    categories: Object.fromEntries(allCategories.map((row) => [row.id, row])),
    products: productsByCategories,
    selectedCategories,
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

export const getAddManufacturer = async (req, res) => {
  res.render("addManufacturer");
};

export const getEditManufacturer = async (req, res) => {
  const { id } = req.params;

  const manufacturer = await selectRow("manufacturers", id);
  if (!manufacturer) {
    throw new NotFoundError("Manufacturer not found");
  }

  res.render("editManufacturer", { manufacturer });
};

export const postManufacturer = [
  validateManufacturer,
  async (req, res) => {
    const errors = validationResult(req);
    if (!errors.isEmpty()) {
      return res.status(400).json({ errors: errors.array() });
    }

    const { name, description, image_url } = matchedData(req);
    const { id } = await insertRow("manufacturers", {
      name,
      description,
      image_url,
    });

    res.redirect(`/manufacturers/${id}`);
  },
];

export const putManufacturer = [
  validatePassword,
  validateManufacturer,
  async (req, res) => {
    const errors = validationResult(req);
    if (!errors.isEmpty()) {
      return res.status(400).json({ errors: errors.array() });
    }

    const { id } = req.params;
    const { name, description, image_url } = matchedData(req);

    const updated = await updateRow("manufacturers", id, {
      name,
      description,
      image_url,
    });
    if (!updated) {
      throw new NotFoundError("Manufacturer not found");
    }

    res.sendStatus(200);
  },
];

export const deleteManufacturer = [
  validatePassword,
  async (req, res) => {
    const { id } = req.params;

    const deleted = await deleteRow("manufacturers", id);
    if (!deleted) {
      throw new NotFoundError("Manufacturer not found");
    }

    res.sendStatus(200);
  },
];
