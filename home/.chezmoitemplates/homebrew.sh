if ! command -v brew >/dev/null 2>&1; then
{{- if eq .chezmoi.os "darwin" }}
  export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
{{- else if eq .chezmoi.os "linux" }}
  export PATH="/home/linuxbrew/.linuxbrew/bin:$PATH"
{{- else }}
  :
{{- end }}
fi
if command -v brew >/dev/null 2>&1; then
  eval "$(brew shellenv)"
fi
