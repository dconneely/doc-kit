# The final answer from OpenCode's `--format json` output, read with `jq -rRs -f`: the text after
# the last step that called tools, or nothing when no step stopped, as when the time limit ended
# the session. Earlier text events are the model's notes between tool calls.
[split("\n")[] | fromjson? | select(type == "object")] as $e
| if any($e[]; .type == "step_finish" and .part.reason == "stop") then
    ([$e | to_entries[] | select(.value.type == "step_finish" and .value.part.reason == "tool-calls") | .key] | max // -1) as $k
    | $e[($k + 1):][] | select(.type == "text") | .part.text
  else empty end
