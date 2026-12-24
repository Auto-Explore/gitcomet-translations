---
title: What is sent and turning AI off
navTitle: AI
description: GitComet Pro's AI features are off by default. See which providers you can use, what each AI action sends, and how to turn AI off completely.
section: pro-ai
sectionTitle: AI
sectionOrder: 105
order: 1
reviewedVersion: "1.1.0"
---

GitComet Pro works without AI. Its AI features are off until you turn them on, and they use a provider you choose and pay for yourself. GitComet's servers never receive your code or your requests.

## Turn AI on or off

Open Global Settings → **AI Providers**. The **AI features** switch controls every AI path. While it is off, nothing AI-related runs and AI views stay empty.

The **Network** line under the switch says, in plain words, where requests go right now. For example: "AI features are off. Nothing is contacted." or "Requests go to api.example.com."

## Providers

Each provider has its own tile and switch. When more than one is on, requests go to the one marked **Default**; select **Make default** to choose it.

- **Local model**: a server on your machine, such as Ollama, llama.cpp or LM Studio. Requests stay on this machine.
- **OpenAI compatible**: any endpoint that speaks the OpenAI API, such as OpenRouter, with your own key.
- **Anthropic Messages**: the Anthropic API with your own key.
- **Claude Code**, **Codex**, **OpenCode** and **GitHub Copilot** command-line tools that you have installed and signed in to.

A command-line tool sends requests to its own provider under your sign-in, so that provider's terms apply. For commit messages, explanations and drafts it runs once per request, on this device, in an empty folder, with its tools off. **Resolve using AI** and AI review reports run it as an agent in a checkout, with the access you choose.

Keys you enter are kept in your operating system's keychain.

## What each AI action sends

Every action that sends an AI request carries the AI mark. Its tooltip says what it asks, what it sends, and which provider, model and effort will answer, before you select it. For example, a commit message draft sends the staged diff and recent commit subjects.

The AI actions in GitComet Pro are:

- drafting a commit message, with **Write a commit message with AI**,
- notes on each hunk and **Explain this change** in History's **AI** tab,
- **Explain** in Review's right-click menu, for the lines you clicked or selected,
- a draft summary of a whole change in Review's **Context** tab,
- drafting a pull request's title and description in Explore,
- an [AI review report](/gitcomet-pro/ai-features/#ai-review-reports) on a pull request, where the coding agents you choose review it and a manager model combines their answers into findings,
- **Resolve using AI**, next to **Abort merge** while a merge has conflicts GitComet cannot resolve itself. It runs your coding agent as a session you can watch, and it never commits.

Nothing is sent in the background. A request starts only when you select an action that carries the mark.
