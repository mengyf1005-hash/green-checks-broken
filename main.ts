import { readFileSync, writeFileSync, mkdirSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

// Deterministic, offline entry writer: copies line.txt byte-for-byte to
// $MAKEFUN_OUTPUT_DIR/entry.txt (or /output/entry.txt by default).
// No network, no randomness, no timestamps.

const here = dirname(fileURLToPath(import.meta.url));
const line: string = readFileSync(join(here, "line.txt"), "utf8");

const outDir: string = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
mkdirSync(outDir, { recursive: true });
writeFileSync(join(outDir, "entry.txt"), line, "utf8");
