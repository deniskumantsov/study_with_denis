
{{- define "basic_labels" -}}
labels:
  app.kubernetes.io/generator: helm
  app.kubernetes.io/date: {{ now | htmlDate }}
  app.kubernetes.io/instance: {{ .Release.Name }}
  app.kubernetes.io/managed-by: {{ .Release.Service }}
  app.kubernetes.io/version: {{ .Chart.AppVersion }}
  helm.sh/chart: {{ .Chart.Name }}-{{ $.Chart.Version | replace "+" "_" }}
{{- end -}}
