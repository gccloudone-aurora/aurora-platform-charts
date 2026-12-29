
{{/*
The workloadIdentity configuration.
*/}}
{{- define "argoFoundation.argocdInstance.workloadIdentity.clientId" -}}
{{- if .Values.components.argoFoundation.argocdInstance.workloadIdentity.enabled -}}
azure.workload.identity/client-id: {{ required "argoFoundation.argocdInstance.workloadIdentity.clientId is required" .Values.components.argoFoundation.argocdInstance.workloadIdentity.clientId | quote }}
{{- end }}
{{- end }}
