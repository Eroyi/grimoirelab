{{/*
Define various environment that referring from other values
*/}}
{{- define "nativeEnv.nginx" -}}
- name: KIBANA_HOST
  value: "http://opensearch-dashboard:{{ include "port.opensearchDashboard" . }}/"
{{- end }}

{{- define "nativeEnv.sortinghat" -}}
- name: SORTINGHAT_DB_USER
  value: "{{ include "cred.database.username" . }}"
- name: SORTINGHAT_DB_PASSWORD
  value: "{{ include "cred.database.password" . }}"
- name: SORTINGHAT_DB_HOST
  value: "grimoirelab-mariadb"
- name: SORTINGHAT_DB_PORT
  value: "3306"
- name: SORTINGHAT_DB_DATABASE
  value: "sortinghat_db"
- name: SORTINGHAT_REDIS_HOST
  value: "grimoirelab-redis-master"
- name: SORTINGHAT_REDIS_PASSWORD
  value: "{{ include "cred.redis.password" . }}"
- name: DJANGO_SETTINGS_MODULE
  value: "sortinghat.config.settings"
- name: SORTINGHAT_CORS_ALLOWED_ORIGINS
  value: "http://localhost:{{ include "port.nginxListen" . }},http://127.0.0.1:{{ include "port.nginxListen" . }},http://0.0.0.0:{{ include "port.nginxListen" . }}"
{{- end }}

{{- define "nativeEnv.sortinghatWorker" -}}
- name: SORTINGHAT_DB_USER
  value: "{{ include "cred.database.username" . }}"
- name: SORTINGHAT_DB_PASSWORD
  value: "{{ include "cred.database.password" . }}"
- name: SORTINGHAT_REDIS_PASSWORD
  value: "{{ include "cred.redis.password" . }}"
- name: SORTINGHAT_REDIS_HOST
  value: "grimoirelab-redis-master"
- name: SORTINGHAT_DB_HOST
  value: "grimoirelab-mariadb"
- name: SORTINGHAT_DB_PORT
  value: "3306"
- name: SORTINGHAT_DB_DATABASE
  value: "sortinghat_db"
- name: DJANGO_SETTINGS_MODULE
  value: "sortinghat.config.settings"
{{- end }}

{{- define "nativeEnv.opensearchDashboard" -}}
- name: OPENSEARCH_HOSTS
  value: "[\"https://opensearch-node:{{ include "port.opensearchNode" . }}\"]"
{{- end }}

{{- define "nativeEnv.opensearchNode" -}}
- name: OPENSEARCH_INITIAL_ADMIN_PASSWORD
  value: "{{ include "cred.opensearchNode.password" . }}"
{{- end }}

{{- define "nativeEnv.mordred" -}}
- name: GITHUB_TOKEN
  value: "{{ .Values.githubToken }}"
{{- end }}

{{- define "nativeEnv.mordred" -}}
{{- end }}