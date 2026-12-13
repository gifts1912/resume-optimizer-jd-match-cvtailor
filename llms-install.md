# Resume Optimizer & JD Match · CVTailor

Resume optimizer and JD match: compare your resume with a job description line by line, show the proof for each requirement or mark it missing, and suggest edits that never invent experience, as tracked changes in your Word file.

## MCP configuration

```json
{
  "mcpServers": {
    "cvtailor": {
      "command": "npx",
      "args": ["-y", "resume-optimizer-jd-match-cvtailor-mcp@latest", "mcp"]
    }
  }
}
```

Node.js 24 or newer is required. The server runs on this computer and does not upload the files it reads.
