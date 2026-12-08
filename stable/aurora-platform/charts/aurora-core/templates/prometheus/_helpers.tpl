{{/*
The image section for Prometheus Operator.
*/}}
{{- define "prometheus.operator.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.prometheus.operator.image "root" .) | fromJson }}
{{- if $img.registry }}
registry: {{ $img.registry  }}
{{- else if .Values.global.container.registry }}
registry: {{ .Values.global.container.registry }}
{{- end }}
{{- if $img.repository }}
repository: {{ $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}

{{/*
The image section for Prometheus Operator Admission Webhooks.
*/}}
{{- define "prometheus.operator.admissionWebhooks.image" -}}
{{- if .Values.components.prometheus.operator.admissionWebhooks.image.registry }}
registry: {{ .Values.components.prometheus.operator.admissionWebhooks.image.registry  }}
{{- else if .Values.global.container.registry }}
registry: {{ .Values.global.container.registry }}
{{- end }}
{{- if .Values.components.prometheus.operator.admissionWebhooks.image.repository }}
repository: {{ .Values.components.prometheus.operator.admissionWebhooks.image.repository }}
{{- end }}
{{- if .Values.components.prometheus.operator.admissionWebhooks.image.tag }}
tag: {{ .Values.components.prometheus.operator.admissionWebhooks.image.tag }}
{{- end }}
{{- if .Values.components.prometheus.operator.admissionWebhooks.image.pullPolicy }}
pullPolicy: {{ .Values.components.prometheus.operator.admissionWebhooks.image.pullPolicy }}
{{- end }}
{{- end }}

{{/*
The image section for Prometheus Operator Config Reloader.
*/}}
{{- define "prometheus.operator.prometheusConfigReloader.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.prometheus.operator.prometheusConfigReloader.image "root" .) | fromJson }}
{{- if $img.registry }}
registry: {{ $img.registry  }}
{{- else if .Values.global.container.registry }}
registry: {{ .Values.global.container.registry }}
{{- end }}
{{- if $img.repository }}
repository: {{ $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}

{{/*
The image section for Prometheus Operator Thanos.
*/}}
{{- define "prometheus.operator.thanos.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.prometheus.operator.thanos.image "root" .) | fromJson }}
{{- if $img.registry }}
registry: {{ $img.registry  }}
{{- else if .Values.global.container.registry }}
registry: {{ .Values.global.container.registry }}
{{- end }}
{{- if $img.repository }}
repository: {{ $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}

{{/*
The image section for AlertManagerSpec.
*/}}
{{- define "prometheus.alertmanager.alertmanagerSpec.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.prometheus.alertmanager.alertmanagerSpec.image "root" .) | fromJson }}
{{- if $img.registry }}
registry: {{ $img.registry  }}
{{- else if .Values.global.container.registry }}
registry: {{ .Values.global.container.registry }}
{{- end }}
{{- if $img.repository }}
repository: {{ $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}

{{/*
The image section for PrometheusSpec.
*/}}
{{- define "prometheus.prometheus.prometheusSpec.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.prometheus.prometheus.prometheusSpec.image "root" .) | fromJson }}
{{- if $img.registry }}
registry: {{ $img.registry  }}
{{- else if .Values.global.container.registry }}
registry: {{ .Values.global.container.registry }}
{{- end }}
{{- if $img.repository }}
repository: {{ $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}

{{/*
The image section for ThanosRulerSpec.
*/}}
{{- define "prometheus.thanosRuler.thanosRulerSpec.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.prometheus.thanosRuler.thanosRulerSpec.image "root" .) | fromJson }}
{{- if $img.registry }}
registry: {{ $img.registry  }}
{{- else if .Values.global.container.registry }}
registry: {{ .Values.global.container.registry }}
{{- end }}
{{- if $img.repository }}
repository: {{ $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}

{{/*
The image section for Thanos Object Storage.
*/}}
{{- define "prometheus.thanos.objstoreConfig" -}}
{{- $os := .Values.components.prometheus.prometheus.prometheusSpec.thanos.objectStorage -}}
{{- $provider := default .Values.global.provider $os.provider -}}
{{- if eq $provider "azure" }}
type: AZURE
config:
    storage_account: {{ required "prometheus..prometheusSpec.thanos.objectStorage.storageAccountName is required!" $os.storageAccountName | quote }}
    container: {{ $os.containerName | quote }}
    endpoint: {{ $os.endpoint | quote }}
    storage_create_container: {{ $os.createContainer }}
    {{- if eq $os.auth "accountKey" }}
    storage_account_key: {{ required "prometheus..prometheusSpec.thanos.objectStorage.storageAccountKey is required when auth=accountKey" $os.storageAccountKey | quote }}
    {{- else }}
    storage_account_key: ""
    {{- end }}
{{- else if eq $provider "gcp" }}
type: GCS
config:
  bucket: {{ required "prometheus.prometheusSpec.thanos.objectStorage.bucketName is required for GCP" $os.bucketName | quote }}
{{- else }}
{{- fail (printf "unsupported Thanos object storage provider %q" $provider) }}
{{- end }}
{{- end }}

{{/*
The image section for Grafana.
*/}}
{{- define "prometheus.grafana.image" -}}
{{- if (and .Values.components.prometheus.grafana.image.registry .Values.components.prometheus.grafana.image.repository) }}
repository: {{ printf "%s/%s" .Values.components.prometheus.grafana.image.registry .Values.components.prometheus.grafana.image.repository }}
{{- else if .Values.components.prometheus.grafana.image.repository }}
repository: {{ printf "%s" .Values.components.prometheus.grafana.image.repository }}
{{- end }}
{{- if .Values.components.prometheus.grafana.image.tag }}
tag: {{ .Values.components.prometheus.grafana.image.tag }}
{{- end }}
{{- if .Values.components.prometheus.grafana.image.pullPolicy }}
pullPolicy: {{ .Values.components.prometheus.grafana.image.pullPolicy }}
{{- end }}
{{- end }}

{{/*
The image section for Grafana Dashboards.
*/}}
{{- define "prometheus.grafana.downloadDashboards.image" -}}
{{- if (and .Values.components.prometheus.grafana.downloadDashboards.image.registry .Values.components.prometheus.grafana.downloadDashboards.image.repository) }}
repository: {{ printf "%s/%s" .Values.components.prometheus.grafana.downloadDashboards.image.registry .Values.components.prometheus.grafana.downloadDashboards.image.repository }}
{{- else if .Values.components.prometheus.grafana.downloadDashboards.image.repository }}
repository: {{ printf "%s" .Values.components.prometheus.grafana.downloadDashboards.image.repository }}
{{- end }}
{{- if .Values.components.prometheus.grafana.downloadDashboards.image.tag }}
tag: {{ .Values.components.prometheus.grafana.downloadDashboards.image.tag }}
{{- end }}
{{- if .Values.components.prometheus.grafana.downloadDashboards.image.pullPolicy }}
pullPolicy: {{ .Values.components.prometheus.grafana.downloadDashboards.image.pullPolicy }}
{{- end }}
{{- end }}

{{/*
The image section for Grafana initChownData.
*/}}
{{- define "prometheus.grafana.initChownData.image" -}}
{{- if (and .Values.components.prometheus.grafana.initChownData.image.registry .Values.components.prometheus.grafana.initChownData.image.repository) }}
repository: {{ printf "%s/%s" .Values.components.prometheus.grafana.initChownData.image.registry .Values.components.prometheus.grafana.initChownData.image.repository }}
{{- else if .Values.components.prometheus.grafana.initChownData.image.repository }}
repository: {{ printf "%s" .Values.components.prometheus.grafana.initChownData.image.repository }}
{{- end }}
{{- if .Values.components.prometheus.grafana.initChownData.image.tag }}
tag: {{ .Values.components.prometheus.grafana.initChownData.image.tag }}
{{- end }}
{{- if .Values.components.prometheus.grafana.initChownData.image.pullPolicy }}
pullPolicy: {{ .Values.components.prometheus.grafana.initChownData.image.pullPolicy }}
{{- end }}
{{- end }}

{{/*
The image section for Grafana Sidecar.
*/}}
{{- define "prometheus.grafana.sidecar.image" -}}
{{- if (and .Values.components.prometheus.grafana.sidecar.image.registry .Values.components.prometheus.grafana.sidecar.image.repository) }}
repository: {{ printf "%s/%s" .Values.components.prometheus.grafana.sidecar.image.registry .Values.components.prometheus.grafana.sidecar.image.repository }}
{{- else if .Values.components.prometheus.grafana.sidecar.image.repository }}
repository: {{ printf "%s" .Values.components.prometheus.grafana.sidecar.image.repository }}
{{- end }}
{{- if .Values.components.prometheus.grafana.sidecar.image.tag }}
tag: {{ .Values.components.prometheus.grafana.sidecar.image.tag }}
{{- end }}
{{- if .Values.components.prometheus.grafana.sidecar.image.pullPolicy }}
pullPolicy: {{ .Values.components.prometheus.grafana.sidecar.image.pullPolicy }}
{{- end }}
{{- end }}

{{/*
The image section for Kube State Metrics.
*/}}
{{- define "prometheus.kubeStateMetrics.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.prometheus.kubeStateMetrics.image "root" .) | fromJson }}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s" $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}

{{/*
The image section for Prometheus Node Exporter.
*/}}
{{- define "prometheus.prometheusNodeExporter.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.prometheus.prometheusNodeExporter.image "root" .) | fromJson }}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s" $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if hasKey $img "distroless" }}
distroless: {{ $img.distroless }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}


{{/*
The image section for Prometheus Blackbox Exporter.
*/}}
{{- define "prometheus.blackboxExporter.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.prometheus.blackboxExporter.image "root" .) | fromJson }}
{{- if $img.registry }}
registry: {{ $img.registry | quote }}
{{- else if and .Values.global.container .Values.global.container.registry }}
registry: {{ .Values.global.container.registry | quote }}
{{- else }}
registry: "quay.io"
{{- end }}
{{- if $img.repository }}
repository: {{ $img.repository | quote }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag | quote }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy | quote }}
{{- end }}
{{- if .Values.components.prometheus.blackboxExporter.imagePullSecrets }}
imagePullSecrets:
  {{- toYaml .Values.components.prometheus.blackboxExporter.imagePullSecrets | nindent 2 }}
{{- end }}
{{- end }}
