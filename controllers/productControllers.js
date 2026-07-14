import { body, matchedData, validationResult } from "express-validator";

import {
  selectAll,
  selectRow,
  insertRow,
  updateRow,
  deleteRow,
  queryDB,
} from "../db/queries.js";
import NotFoundError from "../errors/NotFoundError.js";
import validatePassword from "../middleware/validatePassword.js";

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
  const {
    q: query,
    category,
    manufacturer,
    min_price: minPrice,
    max_price: maxPrice,
    min_inventory: minInventory,
    max_inventory: maxInventory,
  } = req.query;

  if (!query) {
    return res.redirect("/");
  }

  const allCategories = await selectAll("categories");
  const allManufacturers = await selectAll("manufacturers");

  const selectedCategories = Array.isArray(category)
    ? category
    : category
      ? [category]
      : null;
  const selectedManufacturers = Array.isArray(manufacturer)
    ? manufacturer
    : manufacturer
      ? [manufacturer]
      : null;

  const filteredProducts = await queryDB(
    `
      SELECT * FROM products
      WHERE name ILIKE '%' || $1 || '%'
      AND category_id = ANY($2)
      AND manufacturer_id = ANY($3)
      AND price >= $4 AND price <= $5
      AND inventory >= $6 AND inventory <= $7
    `,
    [
      query,
      selectedCategories ?? allCategories.map(({ id }) => id),
      selectedManufacturers ?? allManufacturers.map(({ id }) => id),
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

  res.render("products", {
    query,
    categories: Object.fromEntries(allCategories.map((row) => [row.id, row])),
    manufacturers: Object.fromEntries(
      allManufacturers.map((row) => [row.id, row]),
    ),
    products: productsByCategories,
    selectedCategories,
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

export const getProduct = async (req, res) => {
  const { id } = req.params;

  const product = await selectRow("products", id);
  if (!product) {
    throw new NotFoundError("Product not found");
  }

  res.render("product", {
    product: {
      ...product,
      manufacturer: await selectRow("manufacturers", product.manufacturer_id),
    },
  });
};

export const getAddProduct = async (req, res) => {
  res.render("addProduct", {
    categories: await selectAll("categories"),
    manufacturers: await selectAll("manufacturers"),
  });
};

export const getEditProduct = async (req, res) => {
  const { id } = req.params;

  const product = await selectRow("products", id);
  if (!product) {
    throw new NotFoundError("Product not found");
  }

  res.render("editProduct", {
    product,
    categories: await selectAll("categories"),
    manufacturers: await selectAll("manufacturers"),
  });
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
    const { id } = await insertRow("products", {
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
  validatePassword,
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

    res.sendStatus(200);
  },
];

export const deleteProduct = [
  validatePassword,
  async (req, res) => {
    const { id } = req.params;

    const deleted = await deleteRow("products", id);
    if (!deleted) {
      throw new NotFoundError("Product not found");
    }

    res.sendStatus(200);
  },
];
