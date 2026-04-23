import { selectSlice } from "../db/queries.js";

export const getIndexPage = async (req, res) => {
  res.render("index", {
    categories: await selectSlice("categories", 5),
    manufacturers: await selectSlice("manufacturers", 5),
  });
};
