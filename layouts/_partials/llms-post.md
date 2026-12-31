{{- $body := .RawContent -}}
{{- $body = replaceRE `\{\{<\s*/?\s*rawhtml\s*>\}\}\n?` "" $body -}}
{{- $body = replaceRE `\{\{<\s*x\s+user="([^"]+)"\s+id="([^"]+)"[^>]*>\}\}` "[Post by @$1 on X](https://x.com/$1/status/$2)" $body -}}
{{- $body = replaceRE `(\]\(|(?:src|href)=["'])/` (printf "${1}%s" site.Home.Permalink) $body -}}
# {{ .Title }}

{{ with .Description }}> {{ . }}

{{ end -}}
- Author: {{ .Params.author | default site.Params.author }}
{{- if not .Date.IsZero }}
- Published: {{ .Date.Format "2006-01-02" }}
{{- end }}
- URL: {{ .Permalink }}
{{- with .Params.tags }}
- Tags: {{ delimit . ", " }}
{{- end }}

{{ $body | strings.TrimSpace }}
