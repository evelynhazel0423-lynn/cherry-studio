---
name: convert-documents-to-markdown
description: Convert Word, PowerPoint, Excel, OpenDocument, RTF, EPUB, CSV, and PDF files in the workspace to GitHub-Flavored Markdown. Use when a shell-capable agent needs the structured contents of a document that ordinary text file tools cannot read, or when the user asks to produce a Markdown copy.
license: MIT
metadata:
  author: firecrawl
---

# Convert documents to Markdown

Use Cherry's managed `anydoc` CLI. It converts one local document per invocation and
never prompts.

## Ensure the CLI is available

This workflow requires a shell. Installing a missing executable additionally requires
Cherry's `cli_list` and `cli_install` tools; if they are absent, report that installation
is unavailable instead of trying another path.

1. Run `command -v anydoc` to inspect the agent's effective `PATH`.
2. If it is missing, call `mcp__cherry-tools__cli_list` and find the `anydoc` entry.
3. If `anydoc` is not ready, call the approval-gated
   `mcp__cherry-tools__cli_install` with the live schema's equivalent of:

   ```json
   { "name": "anydoc", "tool": "npm:@firecrawl/anydoc" }
   ```

4. After installation succeeds, run `command -v anydoc` again before converting.

If `cli_install` is unavailable, approval is declined, installation fails, or the
installed package has no native binding for this platform, stop and report that exact
limitation. Do not bypass Cherry with `npm install -g`, `bun x`, `npx`, `mise`, a remote
installer, or a manually downloaded binary.

## Convert

```bash
anydoc "report.docx"                 # Markdown to stdout
anydoc "slides.pptx" -o "slides.md" # write to a file
anydoc - --format csv < "data.csv"   # read CSV from stdin
```

Rules:

1. Supported inputs: `.doc`, `.docx`, `.docm`, `.odt`, `.rtf`, `.epub`, `.pdf`,
   `.ppt`, `.pps`, `.pot`, `.pptx`, `.pptm`, `.ppsx`, `.ppsm`, `.odp`, `.xls`,
   `.xlsx`, `.xlsm`, `.xlsb`, `.ods`, and `.csv`.
2. Quote every input and output path. Resolve ambiguous filenames before running the
   command, and never overwrite an existing output unless the user requested it.
3. The format is detected from file contents. Pass `--format <name>` only when
   detection cannot work, such as CSV from stdin.
4. For a large document, write to a Markdown file with `-o`, then read only the parts
   needed for the task instead of streaming the whole document into context.
5. Exit code `0` means success, `1` means conversion failed, and `2` means the command
   was used incorrectly. Failures print one `anydoc: <message>` line to stderr; report
   it rather than retrying with another installer.
6. Scanned or image-only PDFs require OCR, which anydoc does not provide. Say that OCR
   is required instead of presenting an empty conversion as success.
7. When modifying a Node, Python, or Rust application to convert documents at runtime,
   use the project's dependency mechanism and anydoc library instead of shelling out to
   the managed CLI.

Adapted from Firecrawl's `convert-documents-to-markdown` skill:
https://github.com/firecrawl/anydoc/tree/main/skills/convert-documents-to-markdown
