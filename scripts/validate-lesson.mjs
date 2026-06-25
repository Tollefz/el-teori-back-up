#!/usr/bin/env node
/**
 * Validate lesson source files against V2 + EXAM_FIRST rules.
 *
 * Usage:
 *   node scripts/validate-lesson.mjs
 *   node scripts/validate-lesson.mjs content/lessons/varme-ventilasjon/varmeprinsipper.lesson.json
 *   node scripts/validate-lesson.mjs --module=varme-ventilasjon
 *   node scripts/validate-lesson.mjs --lesson=varmeprinsipper
 */

import path from "path";
import { fileURLToPath } from "url";

import {
  discoverLessonFiles,
  loadLessonFile,
  validateLessonSource,
} from "./lesson-pipeline/lib.mjs";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");
const CONTENT_ROOT = path.join(ROOT, "content", "lessons");

function parseArgs(argv) {
  /** @type {{ module?: string, lesson?: string, target?: string }} */
  const options = {};

  for (const arg of argv) {
    if (arg.startsWith("--module=")) {
      options.module = arg.slice("--module=".length);
      continue;
    }
    if (arg.startsWith("--lesson=")) {
      options.lesson = arg.slice("--lesson=".length);
      continue;
    }
    if (!arg.startsWith("-")) {
      options.target = path.resolve(process.cwd(), arg);
    }
  }

  return options;
}

function main() {
  const options = parseArgs(process.argv.slice(2));
  /** @type {{ lessonPath: string }[]} */
  let files = [];

  if (options.target) {
    files = [{ lessonPath: options.target }];
  } else {
    files = discoverLessonFiles(CONTENT_ROOT, {
      module: options.module,
      lesson: options.lesson,
    });
  }

  if (files.length === 0) {
    console.error("No lesson files found.");
    process.exit(1);
  }

  let failed = 0;

  for (const file of files) {
    console.log(`\nValidating ${path.relative(ROOT, file.lessonPath)}`);

    const source = loadLessonFile(file.lessonPath);
    const result = validateLessonSource(source);

    if (result.warnings.length > 0) {
      console.log("Warnings:");
      for (const warning of result.warnings) {
        console.log(`  ⚠ ${warning}`);
      }
    }

    if (result.errors.length > 0) {
      failed += 1;
      console.log("FAIL");
      for (const error of result.errors) {
        console.log(`  ✗ ${error}`);
      }
      continue;
    }

    console.log(`PASS — ${result.totalWords} words`);
    console.log(`  slug: ${result.lesson.slug}`);
    if (result.document.format === "befaring") {
      console.log(`  format: befaring (${result.document.cases.length} oppdrag)`);
    } else {
      console.log(`  sections: ${result.document.sections.length}`);
    }
  }

  console.log(`\n${files.length - failed}/${files.length} lesson(s) passed.`);

  if (failed > 0) {
    process.exit(1);
  }
}

main();
