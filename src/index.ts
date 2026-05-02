import { startServer } from "./a2a/server";
import { config } from "dotenv";
import { resolve } from "path";

// Load environment variables
config({ path: resolve(__dirname, "../../.env") });

console.log("Starting Illustra A2A Agent Server...");
startServer();
