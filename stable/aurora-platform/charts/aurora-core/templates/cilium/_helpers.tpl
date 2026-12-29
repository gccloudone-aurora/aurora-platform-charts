{{/*
The image section for Cilium.
*/}}
{{- define "cilium.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.cilium.image "root" .) | fromJson -}}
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
The image section for Cilium API Server.
*/}}
{{- define "cilium.apiserver.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.cilium.apiserver.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "quay.io" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- end }}

{{/*
The image section for Cilium API Server ETCD.
*/}}
{{- define "cilium.apiserver.etcd.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.cilium.apiserver.etcd.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "quay.io" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- end }}

{{/*
The image section for Cilium Certgen.
*/}}
{{- define "cilium.certgen.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.cilium.certgen.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "quay.io" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- end }}

{{/*
The image section for Cilium ETCD.
*/}}
{{- define "cilium.etcd.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.cilium.etcd.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "quay.io" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- end }}

{{/*
The image section for Cilium Hubble Relay.
*/}}
{{- define "cilium.hubble.relay.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.cilium.hubble.relay.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "quay.io" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- end }}

{{/*
The image section for Cilium Hubble UI Backend.
*/}}
{{- define "cilium.hubble.ui.backend.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.cilium.hubble.ui.backend.image "root" .) | fromJson -}}
{{- if (and $img.registry .Values.components.cilium.hubble.ui.backend.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "quay.io" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- end }}

{{/*
The image section for Cilium Hubble UI Frontend.
*/}}
{{- define "cilium.hubble.ui.frontend.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.cilium.hubble.ui.frontend.image "root" .) | fromJson -}}
{{- if (and $img.registry .Values.components.cilium.hubble.ui.frontend.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "quay.io" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- end }}

{{/*
The image section for Cilium NodeInit.
*/}}
{{- define "cilium.nodeinit.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.cilium.nodeinit.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "quay.io" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- end }}

{{/*
The image section for Cilium Operator.
*/}}
{{- define "cilium.operator.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.cilium.operator.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "quay.io" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- end }}

{{/*
The image section for Cilium PreFlight.
*/}}
{{- define "cilium.preflight.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.cilium.preflight.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "quay.io" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- end }}

{{/*
The image section for Cilium Envoy.
*/}}
{{- define "cilium.envoy.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.cilium.envoy.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "quay.io" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- end }}

{{/*
The image section for Cilium IPAM.
*/}}
{{- define "cilium.ipam" -}}
{{- if eq .Values.global.provider "azure" }}
ipam:
  mode: kubernetes
{{- else if eq .Values.global.provider "aws" }}
ipam:
  mode: eni

eni:
    enabled: true
    # -- Release IPs not used from the ENI
    awsReleaseExcessIPs: {{ .Values.components.cilium.eni.awsReleaseExcessIPs }}
    # -- Enable ENI prefix delegation
    awsEnablePrefixDelegation: {{ .Values.components.cilium.eni.awsEnablePrefixDelegation }}
    # -- Filter via subnet IDs which will dictate which subnets are going to be used to create new ENIs
    # Important note: This requires that each instance has an ENI with a matching subnet attached
    # when Cilium is deployed. If you only want to control subnets for ENIs attached by Cilium,
    # use the CNI configuration file settings (cni.customConf) instead.
    subnetIDsFilter: {{ .Values.components.cilium.eni.subnetIDsFilter }}
    # -- Filter via tags (k=v) which will dictate which subnets are going to be used to create new ENIs
    # Important note: This requires that each instance has an ENI with a matching subnet attached
    # when Cilium is deployed. If you only want to control subnets for ENIs attached by Cilium,
    # use the CNI configuration file settings (cni.customConf) instead.
    subnetTagsFilter: {{ .Values.components.cilium.eni.subnetTagsFilter }}
{{- end }}
{{- end }}
