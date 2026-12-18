{{/*
Expand the name of the chart.
*/}}
{{- define "chriss-weight-tracker.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "chriss-weight-tracker.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "chriss-weight-tracker.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "chriss-weight-tracker.labels" -}}
helm.sh/chart: {{ include "chriss-weight-tracker.chart" . }}
{{ include "chriss-weight-tracker.selectorLabels" . }}
{{ include "chriss-weight-tracker.partOfLabel" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "chriss-weight-tracker.selectorLabels" -}}
app.kubernetes.io/name: {{ include "chriss-weight-tracker.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
The app this belongs to, for coven's alerts (see docs/deploying-apps.md in omelette-gay/coven). By coven's convention
it's the app's namespace. Not a selector label, as a Deployment's selector can't change
*/}}
{{- define "chriss-weight-tracker.partOf" -}}
weight-tracker
{{- end }}

{{- define "chriss-weight-tracker.partOfLabel" -}}
app.kubernetes.io/part-of: {{ include "chriss-weight-tracker.partOf" . }}
{{- end }}
