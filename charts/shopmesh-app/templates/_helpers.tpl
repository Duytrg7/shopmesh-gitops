{{/*
Files starting with "_" are never rendered into objects; they only hold named templates.
*/}}

{{/* Selector labels: used by the Deployment selector AND the Service selector.
     Never change them after install: a Deployment selector is immutable. */}}
{{- define "shopmesh-app.selectorLabels" -}}
app: {{ .Values.appName | default .Release.Name }}   {{/* canary: v2 release sets appName = product */}}
app.kubernetes.io/instance: {{ .Release.Name }}          {{/* stays unique: two Deployments never share Pods */}}
{{- end }}

{{/* Service selector: ONLY the app name, so the Service sends traffic to every version
     (v1 and v2 Pods). Istio then splits by the version label. */}}
{{- define "shopmesh-app.serviceSelector" -}}
app: {{ .Values.appName | default .Release.Name }}
{{- end }}

{{/* Common labels: selector labels + information about the chart and version. */}}
{{- define "shopmesh-app.labels" -}}
{{ include "shopmesh-app.selectorLabels" . }}
app.kubernetes.io/name: {{ .Chart.Name }}
app.kubernetes.io/version: {{ .Values.image.tag | quote }}
version: {{ .Values.version }}                 {{/* Istio subsets (DestinationRule) select on this */}}
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ .Chart.Name }}-{{ .Chart.Version }}
{{- end }}
