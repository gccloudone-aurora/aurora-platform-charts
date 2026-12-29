{{/*
The image section for Kiali.
*/}}
{{- define "kiali.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.kiali.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
repo: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repo: {{ printf "%s/%s" (default "quay.io" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- if .Values.components.kiali.imagePullSecrets }}
pullSecrets: {{ .Values.components.kiali.imagePullSecrets }}
{{- end }}
{{- end }}

{{/*
The image section for a Kiali Instance.
*/}}
{{- define "kiali.instance.image" -}}
{{- printf "%s/%s" (default "docker.io" .values.global.container.registry) "kiali/kiali" }}
{{- end }}
