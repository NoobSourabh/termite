# AI Chatbot (shadcn.io)

> Source: [React AI Chatbot — shadcn.io](https://www.shadcn.io/ai/chatbot)

Complete ChatGPT-style chatbot interface — streaming, reasoning, model selection, sources, and message branching.

## What's included

- Conversation container with auto-scroll
- Message bubbles (user/assistant) + markdown
- Streaming word-by-word responses
- Collapsible Reasoning blocks
- Source citations (expandable links)
- Model selector with provider logos
- Suggestion pills for quick prompts
- Message branching for regenerated responses
- Prompt input (attachments, mic, web search toggles)

## Components used

| Component | Doc |
|-----------|-----|
| Conversation | https://www.shadcn.io/ai/conversation |
| Message | https://www.shadcn.io/ai/message |
| Prompt Input | https://www.shadcn.io/ai/prompt-input |
| Model Selector | https://www.shadcn.io/ai/model-selector |
| Reasoning | https://www.shadcn.io/ai/reasoning |
| Sources | https://www.shadcn.io/ai/sources |
| Branch | https://www.shadcn.io/ai/branch |
| Suggestion | https://www.shadcn.io/ai/suggestion |
| Loader | https://www.shadcn.io/ai/loader |

## Minimal chat stack (8 components)

For a basic Claude/ChatGPT UI:

1. Conversation
2. Message
3. Prompt Input
4. Loader
5. Reasoning _(optional)_
6. Tool _(optional)_
7. Sources _(optional)_
8. Inline Citation _(optional)_

## Install

Copy install commands from each component page, or use shadcn.io MCP.

## Connect to real AI

Wire to Vercel AI SDK `useChat()` — components accept streaming message parts from the SDK.

## Notes

- All 50 AI components are **free** on shadcn.io
- Uses `streamdown` for streaming-safe markdown
- Pro subscription is for blocks/backgrounds — not AI primitives
