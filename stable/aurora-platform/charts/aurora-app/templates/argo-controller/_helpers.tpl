{{/*
The image section for Argo Controller.
*/}}
{{- define "argoController.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.argoController.image "root" .) | fromJson -}}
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

{{- define "argoController.userInterfaceClusterRoleName" -}}
{{- "argo-workflows-namespace" }}
{{- end }}

{{- define "argoController.argoWorkflowsClusterRoleName" -}}
{{- "argo-workflows-workflows" }}
{{- end }}
