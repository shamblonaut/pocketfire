import { Pool } from "pg";

import { getDatabaseConfiguration } from "./config.js";

return new Pool(getDatabaseConfiguration());
