import { Router } from "express";

import {
  getAllProducts,
  getProduct,
  getAddProduct,
  getEditProduct,
  postProduct,
  putProduct,
  deleteProduct,
} from "../controllers/productControllers.js";

const productRouter = Router();

productRouter.get("/", getAllProducts);
productRouter.get("/add", getAddProduct);
productRouter.get("/:id", getProduct);
productRouter.get("/:id/edit", getEditProduct);
productRouter.post("/", postProduct);
productRouter.put("/:id", putProduct);
productRouter.delete("/:id", deleteProduct);

export default productRouter;
