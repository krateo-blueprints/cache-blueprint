{{- define "cache.name" -}}
{{- .Release.Name | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "cache.labels" -}}
app.kubernetes.io/name: cache
app.kubernetes.io/instance: {{ .Release.Name | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end -}}

{{- define "cache.selectorLabels" -}}
app.kubernetes.io/name: cache
app.kubernetes.io/instance: {{ .Release.Name | quote }}
{{- end -}}

{{- /* The sizes, in MiB: what the data may use, and the container's memory (data plus the program's own needs). */ -}}
{{- define "cache.size" -}}
{{- $sizes := dict "small" (dict "data" 64 "memory" 128 "cpu" "25m") "medium" (dict "data" 256 "memory" 384 "cpu" "50m") "large" (dict "data" 1024 "memory" 1408 "cpu" "100m") -}}
{{- if not (hasKey $sizes .Values.size) -}}{{- fail "size must be small, medium or large" -}}{{- end -}}
{{- get $sizes .Values.size | toJson -}}
{{- end -}}
