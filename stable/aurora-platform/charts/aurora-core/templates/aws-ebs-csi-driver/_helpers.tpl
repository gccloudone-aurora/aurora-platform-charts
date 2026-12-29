{{/*
The image section for the AWS EBS CSI Driver.
*/}}
{{- define "awsEbsCsiDriver.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.awsEbsCsiDriver.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "public.ecr.aws" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}

{{/*
The image section for provisioner.
*/}}
{{- define "awsEbsCsiDriver.provisioner.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.awsEbsCsiDriver.provisioner.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "public.ecr.aws" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}

{{/*
The image section for attacher.
*/}}
{{- define "awsEbsCsiDriver.attacher.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.awsEbsCsiDriver.attacher.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "public.ecr.aws" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}

{{/*
The image section for snapshotter.
*/}}
{{- define "awsEbsCsiDriver.snapshotter.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.awsEbsCsiDriver.snapshotter.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "public.ecr.aws" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}

{{/*
The image section for resizer.
*/}}
{{- define "awsEbsCsiDriver.resizer.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.awsEbsCsiDriver.resizer.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "public.ecr.aws" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}

{{/*
The image section for nodeDriverRegistrar.
*/}}
{{- define "awsEbsCsiDriver.nodeDriverRegistrar.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.awsEbsCsiDriver.nodeDriverRegistrar.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "public.ecr.aws" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}

{{/*
The image section for volumemodifier.
*/}}
{{- define "awsEbsCsiDriver.volumemodifier.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.awsEbsCsiDriver.volumemodifier.image "root" .) | fromJson -}}
{{- if (and $img.registry $img.repository) }}
repository: {{ printf "%s/%s" $img.registry $img.repository }}
{{- else if $img.repository }}
repository: {{ printf "%s/%s" (default "public.ecr.aws" .Values.global.container.registry) $img.repository }}
{{- end }}
{{- if $img.tag }}
tag: {{ $img.tag }}
{{- end }}
{{- if $img.pullPolicy }}
pullPolicy: {{ $img.pullPolicy }}
{{- end }}
{{- end }}
