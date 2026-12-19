# Claude Code OTel exports. Since 2.1.282 project and local settings ignore
# the endpoint, and since 2.1.286 they also drop OTEL_RESOURCE_ATTRIBUTES, so
# the shell owns both. .zshenv, not .zshrc: zsh reads it for a non-login ssh
# shell and a script too. The box name still lives in settings.local.json
# (hostnames are DHCP-unreliable on the Macs); .zshrc reads it the same way.
# The endpoint is a box setting. A box that cannot reach the collector puts its own
# endpoint in ~/.config/agent-kit/otlp-endpoint. An empty file means no export.
if [[ -e ~/.config/agent-kit/otlp-endpoint ]]; then
  _otlp=$(head -1 ~/.config/agent-kit/otlp-endpoint 2>/dev/null)
else
  _otlp=http://vinelab:4317
fi
[[ -n $_otlp ]] && export OTEL_EXPORTER_OTLP_ENDPOINT=$_otlp
unset _otlp
_box=$(sed -n 's/.*host\.name=\([^",]*\).*/\1/p' ~/.claude/settings.local.json 2>/dev/null | head -1)
[[ -n $_box ]] && export OTEL_RESOURCE_ATTRIBUTES="host.name=$_box"
unset _box
