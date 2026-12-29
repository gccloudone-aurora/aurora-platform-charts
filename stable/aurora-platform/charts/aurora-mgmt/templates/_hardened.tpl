{{/*
Resolve an image for global.container.hardened (default false). Images with a hardened build
carry a `hardened` block: when hardened is on, its keys replace the image's own (false and ""
included). The image's own registry is dropped, since it names the upstream registry; the
hardened image comes from hardened.registry or global.container.registry.
aurora-core, aurora-app and aurora-mgmt each carry an identical copy of this file; keep them in sync.

  {{- $img := include "aurora.image" (dict "image" .Values.components.x.image "root" .) | fromJson }}
*/}}
{{- define "aurora.image" -}}
{{- $image := .image | default dict -}}
{{- $out := omit $image "hardened" -}}
{{- if and $image.hardened .root.Values.global.container.hardened -}}
{{- $out = omit $out "registry" -}}
{{- range $key, $value := $image.hardened -}}
{{- $_ := set $out $key $value -}}
{{- end -}}
{{- if not (or $out.registry .root.Values.global.container.registry) -}}
{{- fail (printf "%s is a hardened image: set global.container.registry to a registry that serves it, or turn off global.container.hardened" (compact (list $out.repository $out.name) | join "/")) -}}
{{- end -}}
{{- end -}}
{{- toJson $out -}}
{{- end }}
