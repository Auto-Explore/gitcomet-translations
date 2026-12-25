---
title: AI Features
description: Turn on GitComet Pro's optional AI features, choose a local model, an API endpoint, or a coding agent CLI as the provider, and use AI commit messages, explanations, AI notes, AI review reports, merge conflict help, and coding agent session status.
section: GitComet Pro
sectionTitle: GitComet Pro
sectionOrder: 8
order: 7
reviewedVersion: "1.1.0"
---

GitComet Pro's AI features are optional and **off by default**. Nothing AI-related runs, and nothing is sent anywhere, until you turn them on and set up a provider. Every action that sends an AI request carries an AI mark, so you can tell it apart from the rest of the app.

## Turn on AI and choose a provider

1. Open Global Settings (`Cmd+,` on macOS, `Ctrl+,` on Windows and Linux) and choose **AI Providers**.
2. Turn on **AI features**.
3. Select a provider tile, fill in its settings, and choose **Save**. **Test connection** sends the provider a short test request.

| Provider | What it uses |
| --- | --- |
| **Local model** | A model server on this computer. Requests stay on this machine. |
| **OpenAI compatible** | Any API that speaks the OpenAI format. Enter its **Endpoint** (the base URL, including `/v1` where it needs one), **Model name**, and **API key**. |
| **Anthropic Messages** | Anthropic's Messages API, with your own API key. |
| **Claude Code CLI**, **Codex CLI**, **OpenCode CLI**, **GitHub Copilot CLI** | The coding agent CLI installed on this computer, under your own sign-in to it. GitComet Pro finds it on your `PATH`; enter a **Binary path** to use another. |

Each provider has its own switch. When several are on, requests go to the one marked **Default**; choose **Make default** to change it. The **Network** line at the top of the page always says where requests go, for example **Requests stay on this machine** or **Requests go to** a host.

API keys are kept in your operating system's keychain, never in GitComet Pro's settings file. **Remove** deletes a provider and its saved key.

Turning **AI features** off stops every AI path at once and leaves the AI views empty.

### CLI providers on Windows

On Windows, a CLI installed with npm is started through its `.cmd` file. If GitComet Pro cannot start a CLI, enter the path of its `.exe` or `.cmd` file as the **Binary path**.

## AI commit messages

With staged changes, choose the AI button in the commit box, next to **Previous commit messages**. GitComet Pro writes a message for the staged changes and puts it in the commit box, where you can edit it before committing.

## Explain a change

Open a file's change in History, then run **Explain this change** from the command palette or press `Cmd+Option+E` on macOS or `Ctrl+Alt+E` on Windows and Linux. The explanation appears in the **AI** tab of the sidebar.

**Annotate this change** asks for a short note on each hunk of the selected commit or of your working tree changes, with a risk level for each. Select a note to open its file in the diff. Notes are the model's reading of the change, not a verdict.

## Resolve merge conflicts with AI

When a merge stops with conflicts, History shows **Resolve using AI** next to **Abort merge**. It needs one of the CLI providers; a model endpoint alone cannot edit files.

1. GitComet resolves what it safely can first and stages the files it resolved completely.
2. GitComet Pro then starts the CLI as an agent in your working copy, with the conflicts that are left, a summary of both branches, and any instructions you add.
3. Follow the conversation in the panel that opens. You can change the model, the reasoning effort, and the access level while it runs.

| Access | What the agent may do |
| --- | --- |
| **Sandboxed** | Edit files and run commands. GitComet Pro refuses Git commands that change history. |
| **Ask first** | Every command and edit waits for your approval. |
| **Full access** (default) | Whatever the CLI itself allows. GitComet Pro does not guard the history. |

GitComet Pro stages the files the agent resolves, and never commits. Some files are never handed to the agent and are named with the reason, including files deleted, added, or renamed on one side, submodules, symbolic links, Git LFS files, files that `.gitattributes` merges another way, non-UTF-8 text, and files changed on disk since the merge stopped.

**Stop and close** ends the session. Minimizing the panel keeps the agent working. The repository's tab shows a mark for the session: working, needs attention, done or failed. Quitting, or closing the window or the tab, asks first while the agent is still working.

## AI review reports

On a pull request in [Review](../review/), the **Report** tab holds the AI report. Coding agent CLIs that you choose each review the pull request, and a manager model combines their answers into findings tied to lines. The report gives findings, never a verdict, and posts nothing to the forge.

### Set up and run a review

1. Open the **Report** tab. Under **Reviewers**, choose the CLIs that review, and choose a **Manager**. Codex, Claude Code, GitHub Copilot and OpenCode 1 can review. A model endpoint can be the manager but not a reviewer.
2. Choose the **Permissions** for this run. One level applies to every reviewer.
3. Under **Instructions**, tick the instructions the reviewers should follow.
4. Check the worktree shown above the run button, then choose **Run review**. With **Full permissions**, the button reads **Run · Full access**.

Each reviewer runs its own review in one worktree at the pull request's head. GitComet Pro adds a worktree for the run when no clean one exists and keeps it afterwards.

| Permissions | What the reviewers may do |
| --- | --- |
| **Read only** | Read files in the checkout and run recognised inspection commands. GitComet Pro refuses edits and asks about anything else. |
| **Auto** | Also read files outside the checkout without asking. This can expose private files. |
| **Full permissions** | Read and edit files outside the worktree, run commands and push commits without asking. Use it only for changes you trust. |

The default is **Full permissions**. Set **Default permissions**, the default reviewers and the manager in Global Settings → **Code Review** → **AI report**. Choices you make in the Report tab apply to one run.

To write an instruction, open Global Settings → **Code Review** → **Instructions** and choose **Add instruction**. Give it a name and the text reviewers should read. **Include by default** selects it for every new run. Instructions are saved as plain text on this device, so leave out secrets.

If the pull request changes how a coding agent is configured, for example files under `.claude` or `.codex`, the run waits until you choose **Review with these files in effect**.

### While a review runs

Each reviewer has its own conversation, where you answer its questions and approvals or **Stop** it. **Finish with N reviews** stops the remaining reviewers and gives the manager the N reviews that have finished. **Cancel review** ends the run without a report.

You can keep working while a review runs. Explore's preview of the pull request and the **Coding agents** sidebar section show its status. If you quit during a run, **Save and quit** keeps the finished answers on this device so you can choose **Resume review** in the Report tab later, and **Discard and quit** drops the unfinished run.

### Read the report

**Where to look**, at the head of the report, lists the changed files with how many findings name each, how many recent commits changed the file, and how the complexity of its changed functions moved. The findings follow, each with a severity and the number of reviewers that raised it.

- **Show in code** opens the lines a finding names, and Back returns to the report.
- **Comment** opens Review's comment composer with the finding's text, for you to edit and post.
- **Dismiss** folds a finding away, and **Undo** brings it back. **Copy findings** copies the ones you have not dismissed.
- **Reviewer results** shows each reviewer's own answer.

When the pull request has new commits, the report says which revision it was made for. Findings follow their lines, and a finding whose lines are gone can be posted as a file comment. **Review again** starts a new run.

If the manager gives no summary, **Summarise again** asks it once more, using the same reviews. It is not offered once the pull request has changed.

## Coding agent sessions

GitComet Pro shows the coding agents you run yourself, in their own apps or terminals, while they work on a repository: Claude Code, Codex, OpenCode, and GitHub Copilot CLI. It does not start or drive them.

With AI on and the agent's CLI provider turned on:

- History marks the commit each live session works from, coloured by its status: running, waiting for you, or idle.
- The **Coding agents** sidebar section and a status item list the sessions.
- A session's menu can bring its window to the front or open it in the agent's app, resume it in a terminal, copy its resume command or session id, and open its worktree.

### Session status hooks

Without hooks, GitComet Pro reads the status from what each agent records. For Claude Code and Codex, you can also install hooks that report when a session waits for you. In Global Settings → **AI Providers**, select the agent and choose **Install hooks**. GitComet Pro writes them into the agent's own settings file and copies the file aside first, as `*.before-gitcomet-pro`:

- Claude Code: `~/.claude/settings.json` (or the folder in `CLAUDE_CONFIG_DIR`);
- Codex: `~/.codex/hooks.json` (or the folder in `CODEX_HOME`). Codex asks you to trust new hooks in `/hooks` before it runs them.

Each hook runs GitComet Pro's own command, which records only a session's id, folder, and status, never a prompt. **Uninstall hooks** removes them. If you move the app, install the hooks again.

### Terminal windows on GNOME

On GNOME, only GNOME Shell may bring another app's window to the front. To let a click on an agent raise the terminal window it runs in, choose **Install GNOME extension** under **AI Providers**. The extension lists windows and raises the one GitComet Pro asks for, nothing else. GNOME starts a new extension after you log out and back in.

## Privacy

- **Requests go straight to the provider you chose.** They do not pass through GitComet Pro's servers. With a local model they stay on your computer.
- **Reading agent sessions is metadata only.** GitComet Pro reads session ids, folders, status, times, and session titles from what the agents leave on disk, never prompts or messages. It writes nothing to an agent's settings unless you install hooks.

What a CLI provider can do depends on the feature:

| Feature | Where the CLI runs, and its limit |
| --- | --- |
| Commit messages, explanations and notes | An empty folder, once per request, with its tools off; it keeps nothing. |
| Resolve using AI | Your working copy. The access level limits it; **Full access** leaves the limit to the CLI. |
| AI review reports | The pull request's checkout. **Auto** also reads files outside it. **Full permissions**, the default, also edits them. |

A CLI uses your own sign-in and its own provider.

### What an AI report sends and keeps

Each reviewer CLI reads the pull request's checkout itself. Under **GitComet's notes**, tick the notes reviewers also get. Global Settings → **Code Review** sets which notes start ticked.

The notes cover the pull request's title and description, commit subjects, checks, and the changed files' paths and line counts. They also cover GitComet's own measures, such as complexity, history and code owners. They contain no source text.

Reviewers also get the text of each instruction you tick.

The manager gets the reviewers' answers and the changed file paths.

Reports and reviewers' answers are stored on this device. They are removed when you sign out, remove the forge connection or revoke the repository.
