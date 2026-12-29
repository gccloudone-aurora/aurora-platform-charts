{{/*
The image section for the KEDA Operator.
*/}}
{{- define "keda.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.keda.images.keda.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
registry: {{ $img.registry }}
repository: {{ $img.repository }}
{{- else if $img.repository }}
registry: {{ (default "ghcr.io" .Values.global.container.registry) }}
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
The image section for the KEDA Metrics API Server.
*/}}
{{- define "keda.metricsApiServer.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.keda.images.metricsApiServer.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
registry: {{ $img.registry }}
repository: {{ $img.repository }}
{{- else if $img.repository }}
registry: {{ (default "ghcr.io" .Values.global.container.registry) }}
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
The image section for the KEDA Admission Webhooks.
*/}}
{{- define "keda.webhooks.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.keda.images.webhooks.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
registry: {{ $img.registry }}
repository: {{ $img.repository }}
{{- else if $img.repository }}
registry: {{ (default "ghcr.io" .Values.global.container.registry) }}
repository: {{ $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}
