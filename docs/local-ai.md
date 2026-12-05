# Local AI (Bonsai)

Neovim uses a local Bonsai 2.5 27B model for completion and chat. The model runs under
llama-server, started by the `bonsai.service` systemd user unit, and listens on
`http://127.0.0.1:8080` with an OpenAI-compatible API.

## Completion

Press `<C-y>` in insert mode. [minuet-ai.nvim](https://github.com/milanglacier/minuet-ai.nvim) sends
the code around the cursor to Bonsai, and the suggestions appear in the blink.cmp menu labeled
"Bonsai". Pick one with `<Tab>` / `<C-j>` and accept with `<CR>`.

- While the request runs, the statusline shows `Bonsai` with a spinner. Answers take about 1–4 s.
- Bonsai is only asked when you press `<C-y>`; nothing is sent in the background.
- Pressing `<C-y>` again or moving the cursor during the wait cancels the request.
- If the suggestion only repeats code that already follows the cursor, minuet drops it and the
  message line shows `Bonsai: nothing new to suggest`.
- Long suggestions appear twice: once as the first line only and once as the whole block (`⏎`).

### How it works

Bonsai has no fill-in-the-middle support (llama-server's `/infill` returns nothing), so minuet uses
the chat endpoint (`openai_compatible` provider): it sends the code before and after the cursor in
a prompt and asks for the missing part.

Every request sets `chat_template_kwargs.enable_thinking = false`. With thinking on, the model
spends its token budget reasoning before writing any code, which makes completion unusable.

Settings in `lua/plugins/coding/minuet.lua`:

| Option | Value | Meaning |
| --- | --- | --- |
| `context_window` | 8000 | Characters of surrounding code sent with each request |
| `n_completions` | 1 | Suggestions requested per call |
| `request_timeout` | 5 | Seconds before curl gives up (partial answers are still used) |
| `optional.max_tokens` | 256 | Longest suggestion the model may write |

The blink source is defined in `lua/plugins/coding/cmp.lua` (`providers.minuet`, `timeout_ms = 6000`),
and it is not in the default sources, so it only runs on `<C-y>`.

## Chat

Open CopilotChat with `,cp`, run `:CopilotChatModels` and pick **Bonsai 2.5 27B (local)**.
The provider is defined in `lua/plugins/coding/copilot-chat.lua` and reuses CopilotChat's OpenAI
request format. Thinking stays on in chat, and the reasoning is shown in the chat window.

## The single slot

llama-server runs with `--parallel 1`, so it handles one request at a time:

- Completion requests wait while another client (for example opencode) is generating.
- Each request replaces the slot's cached prompt, so the other client has to reprocess its whole
  context on its next turn.

Starting the server with `NP=2` (an option of `run-bonsai.sh`, set in `bonsai.service`) gives each
client its own slot, at the cost of splitting the 98k-token context between them.

## Troubleshooting

| Symptom | Check |
| --- | --- |
| No spinner after `<C-y>` | You are in insert mode; `:verbose imap <C-y>` points to blink.cmp |
| Spinner, then nothing | Look for `Bonsai: nothing new to suggest`; try on an empty line |
| Requests never finish | `systemctl --user status bonsai` and `curl -s 127.0.0.1:8080/health` |
| Slow answers | Another client is using the slot: `curl -s 127.0.0.1:8080/slots` shows `is_processing` |
| Chat answers with an error | The server is down or still loading: `systemctl --user status bonsai` |

To see the raw requests and responses, set `notify = 'debug'` in the minuet options and check
`:messages`.
