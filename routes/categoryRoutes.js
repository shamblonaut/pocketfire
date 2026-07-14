import { Router } from "express";

import {
  getAllCategories,
  getCategory,
  getAddCategory,
  getEditCategory,
  postCategory,
  putCategory,
  deleteCategory,
} from "../controllers/categoryControllers.js";

const categoryRouter = Router();

categoryRouter.get("/", getAllCategories);
categoryRouter.get("/add", getAddCategory);
categoryRouter.get("/:id", getCategory);
categoryRouter.get("/:id/edit", getEditCategory);
categoryRouter.post("/", postCategory);
categoryRouter.put("/:id", putCategory);
categoryRouter.delete("/:id", deleteCategory);

export default categoryRouter;
