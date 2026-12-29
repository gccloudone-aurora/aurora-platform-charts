
{{/*
The workloadIdentity configuration.
*/}}
{{- define "argoSolution.argocdInstance.workloadIdentity.clientId" -}}
{{- if .Values.components.argoSolution.argocdInstance.workloadIdentity.enabled -}}
azure.workload.identity/client-id: {{ required "argoSolution.argocdInstance.workloadIdentity.clientId is required" .Values.components.argoSolution.argocdInstance.workloadIdentity.clientId | quote }}
{{- end }}
{{- end }}
