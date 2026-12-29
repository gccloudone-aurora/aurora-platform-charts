{{/*
The image section for Fluent Operator.
*/}}
{{- define "fluentOperator.operator.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.fluentOperator.operator.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "docker.io" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}

{{/*
The image section for Fluent Operator initContainer.
*/}}
{{- define "fluentOperator.operator.initContainer.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.fluentOperator.operator.initContainer.image "root" .) | fromJson }}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "docker.io" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag | quote }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}

{{/*
The image section for Fluent Operator Fluentbit.
*/}}
{{- define "fluentOperator.fluentbit.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.fluentOperator.fluentbit.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "docker.io" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}
{{/*
The image section for Kind Fluentd.
Specific sha for v1.15.3 to resolve upstream issue https://github.com/fluent/fluent-operator/issues/1187
*/}}
{{- define "fluentOperator.kindFluentd.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.fluentOperator.fluentd.image "root" .) | fromJson -}}
{{- if (and $img.repository $img.tag) }}
{{- printf "%s/%s:%s" (default "docker.io" .Values.global.container.registry) $img.repository $img.tag }}
{{- else if $img.repository }}
{{- printf "%s/%s:%s" (default "docker.io" .Values.global.container.registry) $img.repository "v1.15.3@sha256:794311919658aee8eb9829836cd6c3437dffd9c7112556d5dc2f01ca3fcb826b" }}
{{- else }}
{{- printf "%s/%s:%s" (default "docker.io" .Values.global.container.registry) "kubesphere/fluentd" "v1.15.3@sha256:794311919658aee8eb9829836cd6c3437dffd9c7112556d5dc2f01ca3fcb826b" }}
{{- end }}
{{- end }}
