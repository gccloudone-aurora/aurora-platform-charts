{{/*  FinOps Agent Image Fields */}}
{{- define "kubecost.finopsagent.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.kubecost.finopsagent.image "root" .) | fromJson -}}
registry: {{ $img.registry | default .Values.global.container.registry | default "icr.io" | quote }}
repository: {{ $img.repository | default "ibm-finops/agent" | quote }}
tag: {{ $img.tag | default "" | toString | quote }}
pullPolicy: {{ $img.pullPolicy | default "IfNotPresent" | quote }}
{{- end -}}

{{/*  Aggregator Image Fields */}}
{{- define "kubecost.aggregator.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.kubecost.aggregator.image "root" .) | fromJson -}}
registry: {{ $img.registry | default .Values.global.container.registry | default "icr.io" | quote }}
repository: {{ $img.repository | default "kubecost/cost-model" | quote }}
tag: {{ $img.tag | default "" | toString | quote }}
{{- end -}}

{{/*  CloudCost Image Fields */}}
{{- define "kubecost.cloudCost.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.kubecost.cloudCost.image "root" .) | fromJson -}}
registry: {{ $img.registry | default .Values.global.container.registry | default "icr.io" | quote }}
repository: {{ $img.repository | default "kubecost/cost-model" | quote }}
tag: {{ $img.tag | default "" | toString | quote }}
{{- end -}}

{{/*  localStore Image */}}
{{- define "kubecost.localStore.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.kubecost.localStore.image "root" .) | fromJson -}}
registry: {{ $img.registry | default .Values.global.container.registry | default "icr.io" | quote }}
repository: {{ $img.repository | default "kubecost/cost-model" | quote }}
tag: {{ $img.tag | default "" | toString | quote }}
{{- end -}}

{{/*  clusterController Image */}}
{{- define "kubecost.clusterController.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.kubecost.clusterController.image "root" .) | fromJson -}}
registry: {{ $img.registry | default .Values.global.container.registry | default "icr.io" | quote }}
repository: {{ $img.repository | default "kubecost/cluster-controller" | quote }}
tag: {{ $img.tag | default "" | toString | quote }}
{{- end -}}

{{/*  frontend Image */}}
{{- define "kubecost.frontend.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.kubecost.frontend.image "root" .) | fromJson -}}
registry: {{ $img.registry | default .Values.global.container.registry | default "icr.io" | quote }}
repository: {{ $img.repository | default "kubecost/frontend" | quote }}
tag: {{ $img.tag | default "" | toString | quote }}
{{- end -}}

{{/*  forecasting Image */}}
{{- define "kubecost.forecasting.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.kubecost.forecasting.image "root" .) | fromJson -}}
registry: {{ $img.registry | default .Values.global.container.registry | default "icr.io" | quote }}
repository: {{ $img.repository | default "kubecost/modeling" | quote }}
tag: {{ $img.tag | default "" | toString | quote }}
{{- end -}}

{{/*  networkCosts Image */}}
{{- define "kubecost.networkCosts.image" -}}
{{- $img := include "aurora.image" (dict "image" .Values.components.kubecost.networkCosts.image "root" .) | fromJson -}}
registry: {{ $img.registry | default .Values.global.container.registry | default "icr.io" | quote }}
repository: {{ $img.repository | default "kubecost/network-costs" | quote }}
tag: {{ $img.tag | default "" | toString | quote }}
{{- end -}}
