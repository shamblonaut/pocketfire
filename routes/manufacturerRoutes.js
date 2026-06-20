import { Router } from "express";

import {
  getAllManufacturers,
  getAddManufacturer,
  getManufacturer,
  postManufacturer,
  putManufacturer,
  deleteManufacturer,
} from "../controllers/manufacturerControllers.js";

const manufacturerRouter = Router();

manufacturerRouter.get("/", getAllManufacturers);
manufacturerRouter.get("/add", getAddManufacturer);
manufacturerRouter.get("/:id", getManufacturer);
manufacturerRouter.post("/", postManufacturer);
manufacturerRouter.put("/:id", putManufacturer);
manufacturerRouter.delete("/:id", deleteManufacturer);

export default manufacturerRouter;
