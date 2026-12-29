{{/*
The image section for Cert Manager Controller.
*/}}
{{- define "certManager.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.certManager.image "root" .) | fromJson }}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "quay.io" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}

{{/*
The image section for Cert Manager Webhook.
*/}}
{{- define "certManager.webhook.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.certManager.webhook.image "root" .) | fromJson }}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "quay.io" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}

{{/*
The image section for Cert Manager Cainjector.
*/}}
{{- define "certManager.cainjector.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.certManager.cainjector.image "root" .) | fromJson }}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "quay.io" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}

{{/*
The image section for Cert Manager ACME Solver.
*/}}
{{- define "certManager.acmesolver.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.certManager.acmesolver.image "root" .) | fromJson }}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "quay.io" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}

{{/*
The image section for Cert Manager Startup API Check.
*/}}
{{- define "certManager.startupapicheck.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.certManager.startupapicheck.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "quay.io" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}

{{/*
The image section for Cert Manager Startup API Check.
*/}}
{{- define "certManager.issuer.dns01Solver" -}}
{{- if eq .Values.global.provider "azure" }}
cnameStrategy: Follow
azureDNS:
    hostedZoneName: {{ required "certManager.issuers.dns01.azure.zone is required" .Values.components.certManager.issuers.dns01.azure.zone }}
    managedIdentity:
        clientID: {{ required "certManager.workloadIdentity.clientId is required" .Values.components.certManager.workloadIdentity.clientId | quote }}
    resourceGroupName: {{ required "certManager.issuers.dns01.azure.resourceGroupName is required" .Values.components.certManager.issuers.dns01.azure.resourceGroupName }}
    subscriptionID: {{ required "certManager.issuers.dns01.azure.subscriptionId is required" .Values.components.certManager.issuers.dns01.azure.subscriptionId }}
{{- else if eq .Values.global.provider "gcp" }}
cloudDNS:
    project: {{ required "certManager.issuers.dns01.gcp.projectId is required" .Values.components.certManager.issuers.dns01.gcp.projectId }}
{{- else if eq .Values.global.provider "aws" }}
cnameStrategy: Follow
route53: {}
{{- end }}
{{- end }}

{{/*
The workloadIdentity configuration.
*/}}
{{- define "certManager.workloadIdentity.clientId" -}}
{{- if .Values.components.certManager.workloadIdentity.enabled -}}
azure.workload.identity/client-id: {{ required "certManager.workloadIdentity.clientId is required" .Values.components.certManager.workloadIdentity.clientId | quote }}
{{- end }}
{{- end }}
