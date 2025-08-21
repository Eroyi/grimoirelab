{{/*
Define various credentials recources
*/}}
{{- define "cred.database.username" -}}
  {{- $username := default "root" .Values.global.credentials.database.username -}}
  {{- $username -}}
{{- end }}

{{- define "cred.database.password" -}}
  {{- $password := default "mar1adb4Gr1m0ir3Lab" .Values.global.credentials.database.password -}}
  {{- $password -}}
{{- end }}

{{- define "cred.opensearchNode.password" -}}
  {{- if .Values.global.credentials.opensearchNode.password -}}
    {{- .Values.global.credentials.opensearchNode.password -}}
  {{- else -}}
    admin
  {{- end -}}
{{- end }}

{{- define "cred.redis.password" -}}
  {{- if .Values.global.credentials.redis.password -}}
    {{- .Values.global.credentials.redis.password -}}
  {{- else if and .Values.redis .Values.redis.auth .Values.redis.auth.password -}}
    {{- .Values.redis.auth.password -}}
  {{- else -}}
    red1s4Grim0ir3Lab
  {{- end -}}
{{- end }}

