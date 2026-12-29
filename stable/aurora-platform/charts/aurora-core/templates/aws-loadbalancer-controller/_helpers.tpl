{{/*
The image section for AWS Load Balancer Controller.
*/}}
{{- define "awsLoadbalancerController.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.awsLoadbalancerController.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "public.ecr.aws" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}
