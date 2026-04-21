import { Router } from "express";

import {
  getAllManufacturers,
  getManufacturer,
  postManufacturer,
  putManufacturer,
  deleteManufacturer,
} from "../controllers/manufacturerControllers.js";

const manufacturerRouter = Router();

manufacturerRouter.get("/", getAllManufacturers);
manufacturerRouter.get("/:id", getManufacturer);
manufacturerRouter.post("/", postManufacturer);
manufacturerRouter.put("/:id", putManufacturer);
manufacturerRouter.delete("/:id", deleteManufacturer);

export default manufacturerRouter;
