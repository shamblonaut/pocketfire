import { Router } from "express";

import {
  getAllManufacturers,
  getManufacturer,
  getAddManufacturer,
  getEditManufacturer,
  postManufacturer,
  putManufacturer,
  deleteManufacturer,
} from "../controllers/manufacturerControllers.js";

const manufacturerRouter = Router();

manufacturerRouter.get("/", getAllManufacturers);
manufacturerRouter.get("/add", getAddManufacturer);
manufacturerRouter.get("/:id", getManufacturer);
manufacturerRouter.get("/:id/edit", getEditManufacturer);
manufacturerRouter.post("/", postManufacturer);
manufacturerRouter.put("/:id", putManufacturer);
manufacturerRouter.delete("/:id", deleteManufacturer);

export default manufacturerRouter;
