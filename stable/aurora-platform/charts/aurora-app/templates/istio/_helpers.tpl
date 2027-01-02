{{/*
The image section for Istio.
*/}}
{{- define "ingressIstioController.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.istio.ingressIstioController.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "ghcr.io" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}

{{/*
Image values for an Istio chart (hub, image, tag, variant), resolved through aurora.image so
global.container.hardened switches to the image's hardened block.
  {{ include "istio.image" (dict "image" .Values.components.istio.cni.image "root" .) }}
*/}}
{{- define "istio.image" -}}
{{- $image := include "aurora.image" . | fromJson -}}
{{- $root := .root -}}
{{- if (and $image.registry $image.repository) }}
hub: {{ printf "%s/%s" $image.registry $image.repository }}
{{- else if $image.repository }}
hub: {{ printf "%s/%s" (default "docker.io" $root.Values.global.container.registry) $image.repository }}
{{- end }}
{{- if $image.name }}
image: {{ $image.name | quote }}
{{- end }}
{{- if $image.tag }}
tag: {{ $image.tag }}
{{- end }}
{{- if $image.pullPolicy }}
imagePullPolicy: {{ $image.pullPolicy }}
{{- end }}
{{- if $root.Values.components.istio.imagePullSecrets }}
imagePullSecrets: {{ $root.Values.components.istio.imagePullSecrets }}
{{- end }}
{{- if hasKey $image "variant" }}
variant: {{ $image.variant | quote }}
{{- end }}
{{- end }}

{{/*
The image section for istiod (global.hub).
*/}}
{{- define "istiod.image" -}}
{{- include "istio.image" (dict "image" .Values.components.istio.istiod.image "root" .) }}
{{- end }}

{{/*
The image section for istiod pilot.
*/}}
{{- define "istiod.pilot.image" -}}
{{- include "istio.image" (dict "image" .Values.components.istio.istiod.pilot.image "root" .) }}
{{- end }}

{{/*
The image section for istiod proxy.
*/}}
{{- define "istiod.proxy.image" -}}
{{- include "istio.image" (dict "image" .Values.components.istio.istiod.proxy.image "root" .) }}
{{- end }}
{{/*
The image section for the istio-init container (global.proxy_init). Sidecar injection takes its
image name from global.proxy_init.image (upstream default proxyv2), not global.proxy.image, so
follow the proxy image name; otherwise hardened pulls {hub}/proxyv2, which does not exist.
*/}}
{{- define "istiod.proxyInit.image" -}}
{{- $proxy := include "aurora.image" (dict "image" .Values.components.istio.istiod.proxy.image "root" .) | fromJson -}}
{{- if $proxy.name }}
image: {{ $proxy.name | quote }}
{{- end }}
{{- end }}

{{/*
The image section for istio-cni.
*/}}
{{- define "istio-cni.image" -}}
{{- include "istio.image" (dict "image" .Values.components.istio.cni.image "root" .) }}
{{- end }}

{{/*
The image section for ztunnel.
*/}}
{{- define "ztunnel.image" -}}
{{- include "istio.image" (dict "image" .Values.components.istio.ztunnel.image "root" .) }}
{{- end }}
