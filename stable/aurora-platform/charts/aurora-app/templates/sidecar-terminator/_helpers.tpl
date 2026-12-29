{{/*
The image section for Sidecar Terminator.
*/}}
{{- define "sidecar-terminator.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.sidecarTerminator.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "ghcr.io" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}

{{/*
The image section for Sidecar Terminator Ephemeral.
*/}}
{{- define "sidecar-terminator-ephemeral.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.sidecarTerminator.terminator.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
image: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
image: {{ printf "%s/%s" (default "docker.io" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- end }}
