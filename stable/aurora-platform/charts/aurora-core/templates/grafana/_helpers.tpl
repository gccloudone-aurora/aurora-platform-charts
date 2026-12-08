{{/*
The image section for Grafana Operator.
*/}}
{{- define "grafana-operator.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.grafana.image "root" .) | fromJson }}
{{- if $img.registry }}
registry: {{ $img.registry  }}
{{- else if .Values.global.container.registry }}
registry: {{ .Values.global.container.registry }}
{{- end }}
{{- if $img.repository }}
repository: {{ $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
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

{{/*
The image for the Grafana instance.
*/}}
{{- define "grafana.instance.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.grafana.instance.image "root" .) | fromJson }}
{{- printf "%s/%s:%s" (default "docker.io" (coalesce $img.registry .Values.global.container.registry)) $img.repository $img.tag }}
{{- end }}
