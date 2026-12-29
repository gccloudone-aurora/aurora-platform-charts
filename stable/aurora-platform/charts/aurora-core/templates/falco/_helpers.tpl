{{/*
The image section for the Falco image.
*/}}
{{- define "falco.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.falco.images.falco.image "root" .) | fromJson -}}
{{- if (and .Values.components.falco.images.falco.registry $img.repository) }}
registry: {{ $img.registry }}
repository: {{ $img.repository }}
{{- else if $img.repository }}
registry: {{ (default "docker.io" .Values.global.container.registry) }}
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
The image section for the Falco Sidekick image.
*/}}
{{- define "falcosidekick.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.falco.images.falcoSideKick.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
registry: {{ $img.registry }}
repository: {{ $img.repository }}
{{- else if $img.repository }}
registry: {{ (default "docker.io" .Values.global.container.registry) }}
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
The image section for the Falco Driver Loader image.
*/}}
{{- define "falcodriverloader.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.falco.images.falcoDriverLoader.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
registry: {{ $img.registry }}
repository: {{ $img.repository }}
{{- else if $img.repository }}
registry: {{ (default "docker.io" .Values.global.container.registry) }}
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
The image section for the falcoctl image.
*/}}
{{- define "falcoctl.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.falco.images.falcoctl.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
registry: {{ $img.registry }}
repository: {{ $img.repository }}
{{- else if $img.repository }}
registry: {{ (default "docker.io" .Values.global.container.registry) }}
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
The image section for the k8s-metacollector image.
*/}}
{{- define "k8smetacollector.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.falco.images.k8sMetacollector.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
registry: {{ $img.registry }}
repository: {{ $img.repository }}
{{- else if $img.repository }}
registry: {{ (default "docker.io" .Values.global.container.registry) }}
repository: {{ $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}
