{{/*
Image values for an Argo Workflows component (registry, repository, tag), resolved through
aurora.image so global.container.hardened switches to the image's hardened block.
  {{ include "argoWorkflow.image" (dict "image" .Values.components.argoWorkflow.workflow.controller.image "root" .) }}
*/}}
{{- define "argoWorkflow.image" -}}
{{- $img := include "aurora.image" . | fromJson -}}
{{- if $img.registry }}
registry: {{ $img.registry }}
{{- else if .root.Values.global.container.registry }}
registry: {{ .root.Values.global.container.registry }}
{{- end }}
{{- if $img.repository }}
repository: {{ $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- end }}

{{/*
The image section for the Controller component of Argo Workflows.
*/}}
{{- define "argoWorkflow.controller.image" -}}
{{- include "argoWorkflow.image" (dict "image" .Values.components.argoWorkflow.workflow.controller.image "root" .) }}
{{- end }}

{{/*
The image section for the Executor component of Argo Workflows.
*/}}
{{- define "argoWorkflow.executor.image" -}}
{{- include "argoWorkflow.image" (dict "image" .Values.components.argoWorkflow.workflow.executor.image "root" .) }}
{{- end }}

{{/*
The image section for the Server component of Argo Workflows.
*/}}
{{- define "argoWorkflow.server.image" -}}
{{- include "argoWorkflow.image" (dict "image" .Values.components.argoWorkflow.workflow.server.image "root" .) }}
{{- end }}

{{/*
The name of the Argo Workflow namespace.
*/}}
{{- define "argoWorkflow.namespace" -}}
{{- "argo-workflow-system" -}}
{{- end -}}
