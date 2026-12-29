{{/*
gatewayAPI.proxyImage returns the private-registry istio-proxy image for the
Gateway API data plane, or empty if global.container.registry is unset.
When a registry is set, the image is:
  {registry}/{repository}/{name}:{tag}[-{variant}]
resolved from istiod.proxy.image through aurora.image, so global.container.hardened switches
it to the hardened istio-proxy. Upstream that is {registry}/istio/proxyv2.
Tag order: istiod.proxy.image.tag, then istiod.image.tag, then
istiod.helm.targetRevision (upstream chart version, e.g. 1.29.7).
Variant order: istiod.proxy.image.variant, then istiod.image.variant.
_configmap.yaml writes this onto the generated Deployment's istio-proxy container.
If this helper is empty, Istio keeps the control-plane default image.
*/}}
{{- define "gatewayAPI.proxyImage" -}}
{{- if and .Values.global.container .Values.global.container.registry }}
{{- $proxy := include "aurora.image" (dict "image" .Values.components.istio.istiod.proxy.image "root" .) | fromJson -}}
{{- $istiod := include "aurora.image" (dict "image" .Values.components.istio.istiod.image "root" .) | fromJson -}}
{{- $registry := trimSuffix "/" (default .Values.global.container.registry $proxy.registry) -}}
{{- $repository := default "istio" (default $istiod.repository $proxy.repository) -}}
{{- $name := default "proxyv2" $proxy.name -}}
{{- $proxyTag := default .Values.components.istio.istiod.helm.targetRevision (default $istiod.tag $proxy.tag) -}}
{{- $proxyVariant := default $istiod.variant $proxy.variant -}}
{{- if $proxyVariant }}
{{- $proxyTag = printf "%s-%s" $proxyTag $proxyVariant -}}
{{- end }}
{{- printf "%s/%s/%s:%s" $registry $repository $name $proxyTag -}}
{{- end }}
{{- end }}
