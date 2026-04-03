import path from "path";
import express from "express";

import indexRouter from "./routes/indexRoutes.js";

const PORT = process.env.PORT || 3000;

const app = express();

app.set("views", path.join(import.meta.dirname, "views"));
app.set("view engine", "ejs");

app.use(express.urlencoded({ entended: true }));
app.use(express.static(path.join(import.meta.dirname, "public")));

app.use("/", indexRouter);

app.listen(PORT, (error) => {
  if (error) throw error;

  console.log("Listening on port " + PORT);
});
