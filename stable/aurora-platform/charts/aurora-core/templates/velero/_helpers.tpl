{{/*
The image section for velero.
*/}}
{{- define "velero.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.velero.image "root" .) | fromJson }}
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
{{- if .Values.components.velero.imagePullSecrets }}
pullSecrets:
  {{- toYaml .Values.components.velero.imagePullSecrets | nindent 2 }}
{{- end }}
{{- end }}

{{/*
The image section for kubectl.
*/}}
{{- define "velero.kubectl.image" -}}
{{- if (and .Values.components.velero.kubectl.image.registry .Values.components.velero.kubectl.image.repository) }}
repository: {{ printf "%s/%s" .Values.components.velero.kubectl.image.registry .Values.components.velero.kubectl.image.repository }}
{{- else if .Values.components.velero.kubectl.image.repository }}
repository: {{ printf "%s/%s" (default "docker.io" .Values.global.container.registry) .Values.components.velero.kubectl.image.repository }}
{{- end }}
{{- if .Values.components.velero.kubectl.image.tag }}
tag: {{ .Values.components.velero.kubectl.image.tag }}
{{- end }}
{{- end }}

{{/*
The image section for velero plugins.
*/}}
{{/*
The Velero object store provider. OpenStack uses the AWS plugin against an S3-compatible endpoint.
*/}}
{{- define "velero.provider" -}}
{{- if eq .Values.global.provider "openstack" -}}
aws
{{- else -}}
{{ .Values.global.provider }}
{{- end -}}
{{- end }}

{{/*
"true" when Velero takes CSI volume snapshots, else empty.
*/}}
{{- define "velero.csi.enabled" -}}
{{- $csi := (.Values.components.velero.volumeSnapshot | default dict).csi | default dict -}}
{{- if $csi.enabled }}true{{ end -}}
{{- end }}

{{/*
"true" when the node agent runs: file system backup, or CSI snapshots with data movement. Else empty.
*/}}
{{- define "velero.nodeAgent.enabled" -}}
{{- $csi := (.Values.components.velero.volumeSnapshot | default dict).csi | default dict -}}
{{- if or .Values.components.velero.fsBackup.enabled (and $csi.enabled $csi.moveData) }}true{{ end -}}
{{- end }}

{{- define "velero.plugin.image" -}}
  {{- $provider := include "velero.provider" . -}}
  {{- $plugin := index .Values.components.velero.plugins $provider | default dict -}}
  {{- $image := include "aurora.image" (dict "image" ($plugin.image | default dict) "root" .) | fromJson -}}
  {{- $registry := coalesce $image.registry .Values.global.container.registry "docker.io" -}}
  {{- $repository := required (printf "Missing velero.plugin.image.repository for provider '%s'" $provider) $image.repository -}}
  {{- $tag := default "latest" $image.tag -}}
  {{- printf "%s/%s:%s" $registry $repository $tag -}}
{{- end }}

{{/*
The backupStorageLocation configuration.
*/}}
{{- define "velero.backupStorageLocation.config" -}}
{{- if eq .Values.global.provider "azure" }}
resourceGroup: {{ required "velero.backupStorage.resourceGroupName is required" .Values.components.velero.backupStorage.resourceGroupName | quote }}
storageAccount: {{ required "velero.backupStorage.storageAccountName is required" .Values.components.velero.backupStorage.storageAccountName | quote }}
subscriptionId: {{ required "velero.backupStorage.subscriptionId is required" .Values.components.velero.backupStorage.subscriptionId | quote }}
{{- else if eq .Values.global.provider "aws" }}
region: ca-central-1
{{- else if eq .Values.global.provider "openstack" }}
region: {{ default "default" .Values.components.velero.backupStorage.region | quote }}
s3Url: {{ required "velero.backupStorage.s3Url is required" .Values.components.velero.backupStorage.s3Url | quote }}
s3ForcePathStyle: "true"
# The AWS SDK's default CRC32 upload checksum isn't supported by every S3-compatible store (e.g. older Ceph RGW).
checksumAlgorithm: {{ default "" .Values.components.velero.backupStorage.checksumAlgorithm | quote }}
{{- else if eq .Values.global.provider "gcp" }}
serviceAccount: {{ required "velero.workloadIdentity.serviceAccountEmail is required" .Values.components.velero.workloadIdentity.serviceAccountEmail | quote }}
{{- with .Values.components.velero.backupStorage.kmsKeyName }}
kmsKeyName: {{ . | quote }}
{{- end }}
{{- with .Values.components.velero.backupStorage.storeEndpoint }}
storeEndpoint: {{ . | quote }}
{{- end }}
{{- with .Values.components.velero.backupStorage.universeDomain }}
universeDomain: {{ . | quote }}
{{- end }}
{{- end }}
{{- end }}

{{/*
The volumeSnapshotLocation configuration.
*/}}
{{- define "velero.volumeSnapshotLocation.config" -}}
{{- if eq .Values.global.provider "azure" }}
resourceGroup: {{ required "velero.volumeSnapshot.resourceGroupName is required" .Values.components.velero.volumeSnapshot.resourceGroupName | quote }}
incremental: true
{{- else if eq .Values.global.provider "aws" }}
region: ca-central-1
{{- else if eq .Values.global.provider "gcp" }}
{{- with .Values.components.velero.volumeSnapshot.snapshotLocation }}
snapshotLocation: {{ . | quote }}
{{- end }}
{{- with .Values.components.velero.volumeSnapshot.project }}
project: {{ . | quote }}
{{- end }}
{{- with .Values.components.velero.volumeSnapshot.volumeProject }}
volumeProject: {{ . | quote }}
{{- end }}
{{- with .Values.components.velero.volumeSnapshot.snapshotType }}
snapshotType: {{ . | quote }}
{{- end }}
{{- end }}
{{- end }}


{{/*
The workloadIdentity configuration.
*/}}
{{- define "velero.workloadIdentity.annotations" -}}
{{- if .Values.components.velero.workloadIdentity.enabled -}}
{{- if eq .Values.global.provider "azure" }}
azure.workload.identity/client-id: {{ required "velero.workloadIdentity.clientId is required" .Values.components.velero.workloadIdentity.clientId | quote }}
{{- else if eq .Values.global.provider "gcp" }}
iam.gke.io/gcp-service-account: {{ required "velero.workloadIdentity.serviceAccountEmail is required" .Values.components.velero.workloadIdentity.serviceAccountEmail | quote }}
{{- end }}
{{- end }}
{{- end }}

