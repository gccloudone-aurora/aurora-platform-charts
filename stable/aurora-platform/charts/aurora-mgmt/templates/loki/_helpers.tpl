{{/*
The image section for Loki.
*/}}
{{- define "loki.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.loki.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
registry: {{ $img.registry }}
repository: {{ $img.repository }}
{{- else if $img.repository }}
registry: {{ default "docker.io" .Values.global.container.registry }}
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
The logStorageLocation configuration.
*/}}
{{- define "loki.logStorageLocation" -}}
{{- if eq .Values.global.provider "azure" }}
accountName: {{ required "loki.logStorageLocation.storageAccountName is required" .Values.components.loki.logStorageLocation.storageAccountName | quote }}
accountKey: {{ required "loki.logStorageLocation.storageAccountKey is required" .Values.components.loki.logStorageLocation.storageAccountKey | quote }}
requestTimeout: 0
{{- else if eq .Values.global.provider "gcp" }}
chunks: {{ required "loki.logStorageLocation.chunkBucket is required" .Values.components.loki.logStorageLocation.chunkBucket | quote }}
ruler: {{ required "loki.logStorageLocation.rulerBucket is required" .Values.components.loki.logStorageLocation.rulerBucket | quote }}
{{- end }}
{{- end }}


{{/*
The image section for cache
*/}}
{{- define "loki.cache.registry" -}}
registry: {{ .Values.global.container.registry | default "docker.io" | quote }}
{{- end -}}
