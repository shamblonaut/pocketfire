import { Router } from "express";

import {
  getAllProducts,
  getProduct,
  postProduct,
  putProduct,
  deleteProduct,
} from "../controllers/productControllers.js";

const productRouter = Router();

productRouter.get("/", getAllProducts);
productRouter.get("/:id", getProduct);
productRouter.post("/", postProduct);
productRouter.put("/:id", putProduct);
productRouter.delete("/:id", deleteProduct);

export default productRouter;
