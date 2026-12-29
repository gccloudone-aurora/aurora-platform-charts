{{/*
The image section for the driver image.
*/}}
{{- define "driver.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.secretsStoreCSIDriver.images.driver.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
repository: "{{ $img.registry }}/{{ $img.repository }}"
{{- else if $img.repository }}
repository: "{{ (default "registry.k8s.io" .Values.global.container.registry) }}/{{ $img.repository }}"
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}

{{/*
The image section for the CRDs image.
*/}}
{{- define "crds.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.secretsStoreCSIDriver.images.crds.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
repository: "{{ $img.registry }}/{{ $img.repository }}"
{{- else if $img.repository }}
repository: "{{ (default "registry.k8s.io" .Values.global.container.registry) }}/{{ $img.repository }}"
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}

{{/*
The image section for the Registrar image.
*/}}
{{- define "registrar.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.secretsStoreCSIDriver.images.registrar.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
repository: "{{ $img.registry }}/{{ $img.repository }}"
{{- else if $img.repository }}
repository: "{{ (default "registry.k8s.io" .Values.global.container.registry) }}/{{ $img.repository }}"
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}
