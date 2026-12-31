import { readFile, writeFile } from "node:fs/promises";

const [input, output] = process.argv.slice(2);
if (!input || !output) {
  throw new Error("Usage: normalize-openapi.mjs <input> <output>");
}

const document = JSON.parse(await readFile(input, "utf8"));

function normalize(value) {
  if (Array.isArray(value)) return value.map(normalize);
  if (!value || typeof value !== "object") return value;

  const result = Object.fromEntries(
    Object.entries(value).map(([key, child]) => [key, normalize(child)]),
  );
  const choices = result.anyOf;
  if (!Array.isArray(choices)) return result;

  const stringChoices = choices.filter((choice) => choice?.type === "string");
  if (
    stringChoices.length === choices.length &&
    stringChoices.some((choice) => !choice.enum)
  ) {
    return { ...result, anyOf: undefined, type: "string" };
  }

  const numericLiterals = choices.every(
    (choice) =>
      choice?.type === "number" &&
      Array.isArray(choice.enum) &&
      choice.enum.length === 1 &&
      typeof choice.enum[0] === "number",
  );
  if (numericLiterals) {
    const numbers = choices.map((choice) => choice.enum[0]);
    return {
      ...result,
      anyOf: undefined,
      type: "number",
      minimum: Math.min(...numbers),
      maximum: Math.max(...numbers),
    };
  }

  return result;
}

await writeFile(output, `${JSON.stringify(normalize(document), null, 2)}\n`);
