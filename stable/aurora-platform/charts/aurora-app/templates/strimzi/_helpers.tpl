{{/*
The image section for Strimzi Kafka Operator.
*/}}
{{- define "strimzi.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.strimzi.image "root" .) | fromJson -}}
{{- if $img.registry }}
registry: {{ default $img.registry .Values.global.container.registry }}
{{- end }}
{{- if $img.repository }}
repository: {{ $img.repository }}
{{- end }}
{{- if $img.name }}
name: {{ $img.name }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}(default "quay.io" .Values.global.container.registry)
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}
