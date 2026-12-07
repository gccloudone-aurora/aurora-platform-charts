{{/*
The image section for Grafana Operator.
*/}}
{{- define "grafana-operator.image" -}}
{{- if .Values.components.grafana.image.registry }}
registry: {{ .Values.components.grafana.image.registry  }}
{{- else if .Values.global.container.registry }}
registry: {{ .Values.global.container.registry }}
{{- end }}
{{- if .Values.components.grafana.image.repository }}
repository: {{ .Values.components.grafana.image.repository }}
{{- end }}
{{- if .Values.components.grafana.image.tag }}
tag: {{ .Values.components.grafana.image.tag }}
{{- end }}
{{- if .Values.components.grafana.image.pullPolicy }}
pullPolicy: {{ .Values.components.grafana.image.pullPolicy }}
{{- end }}
{{- end }}

{{/*
Whether Grafana signs in with Entra ID (Azure AD): azure.enabled (default true) and either the
azure provider or azure.clientId and azure.clientPassword set.
*/}}
{{- define "grafana.azureSSO" -}}
{{- $azure := default (dict) .Values.components.grafana.azure -}}
{{- if and (dig "enabled" true $azure) (or (eq .Values.global.provider "azure") (and $azure.clientId $azure.clientPassword)) -}}
true
{{- end -}}
{{- end }}
