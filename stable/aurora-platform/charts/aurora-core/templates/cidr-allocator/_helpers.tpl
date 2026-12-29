{{/*
The image section for CIDR Allocator.
*/}}
{{- define "cidrAllocator.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.cidrAllocator.image "root" .) | fromJson -}}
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
