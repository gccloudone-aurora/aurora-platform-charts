{{/*
Resolve an image for global.container.hardened (default false). Images with a hardened build
carry a `hardened` block: when hardened is on, its keys replace the image's own.

  {{- $img := include "aurora.image" (dict "image" .Values.components.x.image "root" .) | fromJson }}
*/}}
{{- define "aurora.image" -}}
{{- $image := .image | default dict -}}
{{- $out := omit $image "hardened" -}}
{{- if and $image.hardened .root.Values.global.container.hardened -}}
{{- $out = merge (deepCopy $image.hardened) $out -}}
{{- if not (or $out.registry .root.Values.global.container.registry) -}}
{{- fail (printf "%s is a hardened image: set global.container.registry to a registry that serves it, or turn off global.container.hardened" $out.repository) -}}
{{- end -}}
{{- end -}}
{{- toJson $out -}}
{{- end }}
