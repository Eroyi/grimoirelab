{{/*
  Mordred projects configuration
*/}}
{{- define "config.mordredProjects" -}}
{
  "your-org": {
    "meta": {
      "title": "Your Organization Analytics"
    },
    "git": [
      "https://github.com/your-org/repository-1.git",
      "https://github.com/your-org/repository-2.git",
      "https://github.com/your-org/repository-3.git"
    ],
    "github": [
      "https://github.com/your-org/repository-1",
      "https://github.com/your-org/repository-2",
      "https://github.com/your-org/repository-3"
    ]
  }
}
{{- end }}