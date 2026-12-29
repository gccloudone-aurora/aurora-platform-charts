{{/*
The image section for gatekeeper.
*/}}
{{- define "gatekeeper.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.gatekeeper.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "docker.io" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- if (and $img.registry $img.crdRepository) }}
crdRepository: {{ printf "%s/%s" $img.registry $img.crdRepository }}
{{- else if $img.crdRepository }}
crdRepository: {{ printf "%s/%s" (default "docker.io" .Values.global.container.registry) $img.crdRepository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- if .Values.components.gatekeeper.imagePullSecrets }}
pullSecrets:
  {{- toYaml .Values.components.gatekeeper.imagePullSecrets | nindent 2 }}
{{- end }}
{{- end }}

{{/*
The image section for gatekeeper postInstall.
*/}}
{{- define "gatekeeper.postInstall.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.gatekeeper.postInstall.image "root" .) | fromJson -}}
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
{{- if .Values.components.gatekeeper.imagePullSecrets }}
pullSecrets:
  {{- toYaml .Values.components.gatekeeper.imagePullSecrets | nindent 2 }}
{{- end }}
{{- end }}

{{/*
The image section for gatekeeper postInstall probeWebhook.
*/}}
{{- define "gatekeeper.postInstall.probeWebhook.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.gatekeeper.postInstall.probeWebhook.image "root" .) | fromJson -}}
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
{{- end }}

{{/*
The image section for gatekeeper postUpgrade.
*/}}
{{- define "gatekeeper.postUpgrade.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.gatekeeper.postUpgrade.image "root" .) | fromJson -}}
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
{{- if .Values.components.gatekeeper.imagePullSecrets }}
pullSecrets:
  {{- toYaml .Values.components.gatekeeper.imagePullSecrets | nindent 2 }}
{{- end }}
{{- end }}

{{/*
The image section for gatekeeper preUninstall.
*/}}
{{- define "gatekeeper.preUninstall.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.gatekeeper.preUninstall.image "root" .) | fromJson -}}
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
{{- if .Values.components.gatekeeper.imagePullSecrets }}
pullSecrets:
  {{- toYaml .Values.components.gatekeeper.imagePullSecrets | nindent 2 }}
{{- end }}
{{- end }}
