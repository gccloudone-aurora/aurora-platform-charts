{{/*
The image section for the vaultAgent image.
*/}}
{{- define "vaultAgent.injector.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.vaultAgent.injector.image "root" .) | fromJson -}}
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
The image section for the vaultAgent agentImage.
*/}}
{{- define "vaultAgent.injector.agentImage" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.vaultAgent.injector.agentImage "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "docker.io" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- end }}
