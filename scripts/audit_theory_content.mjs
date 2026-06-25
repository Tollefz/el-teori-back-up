import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const sql = fs.readFileSync(
  path.join(__dirname, "..", "supabase", "seed", "phase1_lessons_content.sql"),
  "utf8",
);

const parts = sql.split(/\n  -- ([a-z-]+)\/([a-z0-9-]+)\n/);
for (let i = 1; i < parts.length; i += 3) {
  const mod = parts[i];
  const slug = parts[i + 1];
  const body = parts[i + 2] ?? "";
  const m = body.match(
    /'[a-z0-9-]+',\n    '([^']+)',\n    '([^']*)',\n    '((?:[^']|'')*)/,
  );
  if (!m) continue;
  const title = m[1];
  const summary = m[2];
  const content = m[3].replace(/''/g, "'");
  const words = content.split(/\s+/).filter(Boolean).length;
  const sections = (content.match(/^## /gm) || []).length;
  const examples = (content.match(/eksempel|f\.eks\.|beregning/gi) || []).length;
  const refs = body.match(/competence_refs":\[([^\]]+)\]/);
  console.log(
    `${mod}/${slug}\t${words}w\t${sections}sec\t${examples}ex\t${refs?.[1] ?? ""}\t${title}`,
  );
}
