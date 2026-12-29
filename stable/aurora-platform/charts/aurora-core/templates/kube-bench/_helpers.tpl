{{/*
The image section for kubebench.
*/}}
{{- define "kubebench.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.kubebench.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository $img.tag) }}
{{- printf "%s/%s:%s" $img.registry $img.repository $img.tag }}
{{- else if (and $img.repository $img.tag) }}
{{- printf "%s/%s:%s" (default "docker.io" .Values.global.container.registry) $img.repository $img.tag }}
{{- else }}
{{- printf "%s/%s:%s" "docker.io" "busybox" "latest" }}
{{- end }}
{{- end }}

{{/*
The cronjob command section based on cloud provider
*/}}
{{- define "cronjob.command" -}}
{{- if ne (join "" .Values.components.kubebench.cronjob.command) "" -}}
{{ toJson .Values.components.kubebench.cronjob.command }}
{{- else -}}
{{- if eq "azure" .Values.global.provider -}}
["kube-bench", "run", "--targets", "node"]
{{- else if eq "aws" .Values.global.provider -}}
["kube-bench", "run", "--targets", "node"]
{{- else -}}
["kube-bench"]
{{- end }}
{{- end }}
{{- end -}}
