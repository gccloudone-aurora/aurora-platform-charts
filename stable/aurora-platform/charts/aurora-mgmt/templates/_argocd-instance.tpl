{{/*
Image values for the argocd-instance chart, which takes imageRegistry.host/repository and
image.name/version instead of registry/repository/tag. Resolved through aurora.image, so
global.container.hardened switches to the image's hardened block.
  {{ include "argocdInstance.image" (dict "image" .Values.components.argoFoundation.argocdInstance.image "default" "quay.io" "root" .) }}
*/}}
{{- define "argocdInstance.image" -}}
{{- $image := include "aurora.image" (dict "image" .image "root" .root) | fromJson -}}
imageRegistry:
  host: {{ coalesce $image.registry .root.Values.global.container.registry .default | quote }}
  repository: ""
image:
  name: {{ required "argocdInstance image.repository is required" $image.repository | quote }}
  {{- with $image.tag }}
  version: {{ . | quote }}
  {{- end }}
{{- end }}
