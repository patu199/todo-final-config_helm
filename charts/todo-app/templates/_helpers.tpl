{{- define "todo-app.fullname" -}}
{{- default .Chart.Name .Values.fullnameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/* selector labels: immutable, keep minimal */}}
{{- define "todo-app.selectorLabels" -}}
app.kubernetes.io/name: {{ include "todo-app.fullname" . }}
{{- end -}}

{{/* common labels: every resource gets student-id */}}
{{- define "todo-app.labels" -}}
{{ include "todo-app.selectorLabels" . }}
student-id: {{ .Values.studentId | quote }}
{{- with .Values.environment }}
app.kubernetes.io/environment: {{ . }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version }}
{{- end -}}

{{/* image: repository:tag where tag = "<tag>@sha256:..." (digest-pinned) */}}
{{- define "todo-app.image" -}}
{{- $tag := required "image.tag is required (<tag>@sha256:...)" .Values.image.tag -}}
{{- if eq (toString $tag) "latest" -}}
{{- fail "image.tag must not be latest" -}}
{{- end -}}
{{- printf "%s:%s" .Values.image.repository (toString $tag) -}}
{{- end -}}
