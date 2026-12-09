{{/*
The image section for the trivy-operator image.
*/}}
{{- define "trivy.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.trivy.image "root" .) | fromJson }}
{{- if $img.registry }}
registry: {{ $img.registry  }}
{{- else if .Values.global.container.registry }}
registry: {{ .Values.global.container.registry }}
{{- else }}
registry: {{ default "docker.io" .Values.global.container.registry }}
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
{{- with .Values.components.trivy.imagePullSecrets }}
pullSecrets:
{{ toYaml . | nindent 2 }}
{{- end }}
{{- end }}

{{/*
The image section for the Trivy server.
*/}}
{{- define "trivy.server.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.trivy.server.image "root" .) | fromJson }}
{{- toYaml $img }}
{{- end }}
