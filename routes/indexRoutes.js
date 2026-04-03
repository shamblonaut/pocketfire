import { Router } from "express";

import { getIndexPage } from "../controllers/indexControllers.js";

const indexRouter = Router();

indexRouter.get("/", getIndexPage);

export default indexRouter;
