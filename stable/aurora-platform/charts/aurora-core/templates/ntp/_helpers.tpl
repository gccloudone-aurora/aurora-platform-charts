{{/*
The image section for ntp.
*/}}
{{- define "ntp.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.ntp.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository $img.tag) }}
{{- printf "%s/%s:%s" $img.registry $img.repository $img.tag }}
{{- else if (and $img.repository $img.tag) }}
{{- printf "%s/%s:%s" (default "docker.io" .Values.global.container.registry) $img.repository $img.tag }}
{{- else }}
{{- printf "%s/%s:%s" "docker.io" "busybox" "latest" }}
{{- end }}
{{- end }}
