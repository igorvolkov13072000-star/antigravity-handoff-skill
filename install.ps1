$ErrorActionPreference = 'Stop'
$baseUrl = 'https://raw.githubusercontent.com/igorvolkov13072000-star/antigravity-handoff-skill/main'
$dst = Join-Path $env:USERPROFILE '.gemini\config\skills\handoff'
$agentsDst = Join-Path $dst 'agents'
New-Item -ItemType Directory -Path $agentsDst -Force | Out-Null

Invoke-WebRequest -UseBasicParsing -Uri "$baseUrl/SKILL.md" -OutFile (Join-Path $dst 'SKILL.md')
Invoke-WebRequest -UseBasicParsing -Uri "$baseUrl/agents/openai.yaml" -OutFile (Join-Path $agentsDst 'openai.yaml')

Write-Host "Done! Skill 'handoff' installed to: $dst" -ForegroundColor Green
Write-Host 'Open a new conversation in Antigravity to use /handoff.' -ForegroundColor Cyan
