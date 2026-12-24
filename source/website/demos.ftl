### The demo videos: https://gitcomet.dev/videos/
### The videos themselves are English: they show GitComet's English interface.
### Each video has its name, the title and the description for search engines, the text under the video,
### the text of a link to the feature, and the written steps. Keep the names of keys, menus and buttons
### recognisable for someone who follows the steps in the application.

## GitComet in 44 Seconds

# Video “GitComet in 44 Seconds”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
video-intro = GitComet in 44 Seconds
    .search-title = GitComet in 44 seconds: a fast Git GUI tour
    .search-description = A 44-second tour of GitComet, a fast open source Git GUI: open repositories as tabs, find a commit, review its diff and make a focused commit.
    .description = Open repositories and worktrees as tabs, find a commit, review its changes and make a focused commit. This short tour follows an everyday Git workflow in GitComet.
    .feature = Explore GitComet features
    .step-1 = Press Ctrl+N to open a new window. Drop several repository folders onto the welcome screen to open them as tabs.
    .step-2 = Open repositories and linked worktrees from the sidebar. Use Ctrl+Tab to switch between tabs.
    .step-3 = Press Ctrl+F to find commits in the log, then select a commit to review its changes.
    .step-4 = Use Alt+Down to move to the next change and F4 to move to the next file.
    .step-5 = Press Space to stage a file and move on. Write a commit message, then press Ctrl+Enter to commit the staged changes.

## Worktrees, Files and Branches

# Video “Worktrees, Files and Branches”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
video-worktrees = Worktrees, Files and Branches
    .search-title = Git worktrees, files and branches in a Git GUI
    .search-description = See another Git worktree’s uncommitted changes from the log, duplicate and rename files, and create a branch without leaving GitComet.
    .description = Inspect another worktree’s uncommitted changes from the log, duplicate and rename a file in the sidebar, then create and check out a branch without leaving GitComet.
    .feature = Explore the daily workflow
    .step-1 = Select Worktree changes in the log to inspect the uncommitted files in a linked worktree without opening another tab.
    .step-2 = Use Alt+Down to step through the changes in the diff.
    .step-3 = Open the Files sidebar, select a file and press Ctrl+D to duplicate it. Rename the copy in place.
    .step-4 = Press Ctrl+P to open the command palette and choose the command to create a branch.
    .step-5 = Enter the new branch name with Checkout selected, then press Enter to create the branch and switch to it.

## Travel Through Your History

# Video “Travel Through Your History”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
video-history = Travel Through Your History
    .search-title = Revert a Git merge and browse history visually
    .search-description = Switch Git history views, revert a mistaken merge while keeping history, and branch a hotfix from an earlier release in GitComet.
    .description = Choose a history view, revert a mistaken merge while preserving history, and create a hotfix branch from an earlier release. GitComet also shows another worktree’s changes directly in the log.
    .feature = Explore history and comparisons
    .step-1 = Change the history mode to First-parent to follow the mainline, Merges only to inspect merges, or All branches to see the wider graph.
    .step-2 = Select the mistaken merge and press R to revert it. Choose the parent belonging to main as the mainline to keep.
    .step-3 = Confirm the revert. GitComet creates a new commit undoing the merge’s changes while keeping the earlier history intact.
    .step-4 = Right-click a commit from an earlier release and choose Create branch from this commit. Name the hotfix branch and check it out.
    .step-5 = Select another worktree’s changes in the log to inspect its work in progress without switching tabs.

## Merge Conflicts, Solved

# Video “Merge Conflicts, Solved”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
video-merge = Merge Conflicts, Solved
    .search-title = Resolve Git merge conflicts visually
    .search-description = GitComet resolves the unambiguous Git merge conflicts for you, then lets you take a side or keep both for the rest before committing.
    .description = Resolve a Git merge with two conflicted files. GitComet handles the unambiguous conflicts, then lets you choose a side or keep both changes before committing the result.
    .feature = Explore the merge tool
    .step-1 = Merge the feature branch into main. GitComet shows the files that still contain conflicts.
    .step-2 = Open the first file. Its unambiguous conflicts are already resolved; review the output, then save and stage it.
    .step-3 = Open the remaining conflicted file. Review the base, local and remote versions alongside the resolved output.
    .step-4 = Press C to take the remote side for the current conflict. Press Shift+F3 to move to the next conflict, then D to keep both sides.
    .step-5 = Review the combined result, save and stage the file, and commit the merge.

## Rewrite History, Cleanly

# Video “Rewrite History, Cleanly”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
video-rebase = Rewrite History, Cleanly
    .search-title = Git interactive rebase: squash, reorder, reword
    .search-description = Clean up a branch with interactive rebase in GitComet: autosquash fixup commits, drag commits to reorder them and reword unclear messages.
    .description = Clean up a branch with GitComet’s interactive rebase editor. Fold fixup commits into their targets, reorder the remaining commits and replace an unclear commit message before completing the rebase.
    .feature = Explore history rewriting
    .step-1 = Open an interactive rebase for the feature branch from the commit actions menu.
    .step-2 = Use autosquash to fold fixup commits into the commits they amend. Review the resulting sequence in the editor.
    .step-3 = Drag commits into the order you want them to appear in the branch history.
    .step-4 = Choose Reword for the vague commit message and continue the rebase. Enter a descriptive message when prompted and save it.
    .step-5 = Review the completed branch history to confirm that the commits are ordered and named as intended.

## Stage Only What Matters

# Video “Stage Only What Matters”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
video-staging = Stage Only What Matters
    .search-title = Stage individual lines in Git (partial staging)
    .search-description = Stage only the lines you want from a file, discard a debug line and edit a typo in place, then commit each change separately in GitComet.
    .description = Turn several edits in one file into focused commits. Select and stage just the fix, discard a debug line, and edit a remaining typo directly in GitComet before committing the rest.
    .feature = Explore line-level staging
    .step-1 = Select the changed lines belonging to the fix in the diff and stage only those lines.
    .step-2 = Discard the leftover debug line while keeping the other intended edits.
    .step-3 = Write a message for the staged fix and press Ctrl+Enter to commit it on its own.
    .step-4 = Press Alt+E to edit the remaining typo in place. Press Ctrl+S to save the file and return to the diff.
    .step-5 = Press Space to stage the remaining change, then commit it separately. The history now contains two focused commits.

## Pick the Fix, Leave the Rest

# Video “Pick the Fix, Leave the Rest”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
video-cherry-pick = Pick the Fix, Leave the Rest
    .search-title = Git cherry-pick and squash commits in a GUI
    .search-description = Cherry-pick one fix from a feature branch onto main in GitComet, then squash two unpushed commits into one before pushing.
    .description = Bring one fix from a feature branch onto main without merging the rest of the branch. Then squash two unpushed commits into a single commit before pushing.
    .feature = Explore cherry-pick and squash
    .step-1 = Mark main for comparison, then compare the feature branch with it to identify the fix you need.
    .step-2 = With main checked out, right-click the fix commit and choose Cherry-pick. Only that commit’s changes come onto main.
    .step-3 = Review the new commit and the other unpushed commit on main.
    .step-4 = Shift-select the two commits, open their actions menu and choose Squash 2 commits.
    .step-5 = Review the combined message and complete the squash. The selected changes are now one commit, ready to push.

## Make It Yours

# Video “Make It Yours”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
video-themes = Make It Yours
    .search-title = Git GUI themes, text size and workspaces
    .search-description = Change text size, switch between 31 built-in themes and give each GitComet workspace its own look. Changes apply as you work.
    .description = Adjust text size, switch between GitComet’s built-in themes and open another workspace with its own appearance. Theme changes appear immediately as you work.
    .feature = Explore themes and customization
    .step-1 = Press Ctrl+, to open Settings and select Appearance.
    .step-2 = Adjust the interface text size to make the application comfortable to read.
    .step-3 = Choose from the 31 built-in themes shown in this recording. The application updates as you select a theme.
    .step-4 = Press Ctrl+Shift+R to open the repository and workspace switcher, then choose another workspace.
    .step-5 = Notice that each workspace keeps its own theme, making the two work contexts easier to distinguish.

## Borrow Changes, Commit Later

# Video “Borrow Changes, Commit Later”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
video-apply-changes = Borrow Changes, Commit Later
    .search-title = Copy files from another Git branch, no commit
    .search-description = Bring selected files over from another Git branch without its commits. GitComet stages them so you can review before committing.
    .description = Apply selected files from another branch without bringing over its commits. GitComet stages the chosen changes on your current branch so you can review them before creating a commit.
    .feature = Explore repository actions
    .step-1 = With main checked out, compare the feature branch with main to see which files differ.
    .step-2 = Ctrl-click the changed files you want to bring over, leaving the other files unselected.
    .step-3 = Choose Apply changes. When asked whether to commit the applied changes, choose No.
    .step-4 = Return to the working tree. The selected changes are staged on main, and no new commit has been created.
    .step-5 = Review the staged diff, adjust the changes if needed and commit when you are ready.

## Diffs You Can Actually Read

# Video “Diffs You Can Actually Read”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
video-diffs = Diffs You Can Actually Read
    .search-title = Markdown, Mermaid and image diffs in Git
    .search-description = Review rendered Markdown, Mermaid diagrams, tables and image changes side by side in GitComet, or switch back to the source text.
    .description = Review rendered Markdown, Mermaid diagrams, tables and image changes in GitComet. Compare before and after side by side, or switch back to source text when you need the exact edit.
    .feature = Explore diff and preview tools
    .step-1 = Open a changed Markdown document in the diff. Its preview renders the document, including tables and Mermaid diagrams.
    .step-2 = Press Alt+S to compare the rendered before and after versions side by side.
    .step-3 = Switch to source text to inspect the exact Markdown and diagram syntax that changed.
    .step-4 = Open the changed SVG image to compare the two versions visually, side by side.

## Diff the Code, Not the Lines

# Video “Diff the Code, Not the Lines”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
video-difftastic = Diff the Code, Not the Lines
    .search-title = Difftastic structural diffs built into a Git GUI
    .search-description = Difftastic structural diffs are built into GitComet: see the changed tokens, not lines, and spot formatting-only changes. No extra install.
    .description = Compare code structure with Difftastic, built into GitComet 0.3.1. See the changed tokens in a wrapped component, spot an edit in reformatted HTML and recognize formatting-only changes. Available in split and inline views, with no extra installation.
    .feature = Explore Difftastic in GitComet
    .step-1 = Open the changed TSX component in the line-by-line diff. A new wrapper and indentation changes mark much of the component as changed.
    .step-2 = Open the diff viewer’s cog and choose Difftastic under Diff engine. The highlights now focus on changed tokens while unchanged code stays readable.
    .step-3 = Open the reformatted HTML file. Difftastic highlights the minimum password length changing from 8 to 12 amid the line wrapping.
    .step-4 = Open the reformatted price-formatting function. GitComet reports No syntactic changes; text differs, with Show line changes available to inspect the text edits.
    .step-5 = Press Ctrl+, to open Settings, select Diff and choose Difftastic under Diff engine to make it your default. It works in both split and inline views.

## Don’t Miss What’s New, Fetch Automatically

# Video “Don’t Miss What’s New, Fetch Automatically”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
video-auto-fetch = Don’t Miss What’s New, Fetch Automatically
    .search-title = Automatic git fetch for every open repository
    .search-description = Turn on automatic fetch and GitComet fetches every open repository in the background, so new commits appear on each tab.
    .description = Turn on automatic fetch and GitComet fetches every open repository in the background, so new commits show up on each tab. GitComet 0.3.3 also lets you fix an older commit message, hide a remote, focus history on a branch and open a branch in a worktree.
    .feature = Explore repository actions
    .step-1 = Press Ctrl+, to open Settings, select Remotes and turn on Automatically fetch repositories. Set how many minutes to wait between fetches.
    .step-2 = GitComet fetches every open repository in the background without pulling. Each repository tab shows its number of incoming commits, and the sidebar shows how far main is behind and ahead.
    .step-3 = Select a commit three commits back and click the pencil in Commit details. Fix the typo in its message and press Ctrl+Enter to update the commit.
    .step-4 = Right-click a remote in the sidebar and choose Hide from history graph. Its branches no longer appear in the history.
    .step-5 = Right-click a branch and choose Focus to show only its history. Stop focus returns to the full graph.
    .step-6 = Right-click a branch and choose Open in new worktree, then press Enter to add it. For a branch already checked out in a worktree, choose Open worktree to jump straight to its tab.

## Keep Your Hands on the Keyboard

# Video “Keep Your Hands on the Keyboard”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
video-keyboard = Keep Your Hands on the Keyboard
    .search-title = Git keyboard shortcuts: review, stage and push
    .search-description = Review a commit, stage changes block by block and commit and push with keyboard shortcuts in GitComet 0.3.4. Find any shortcut in a searchable cheat sheet.
    .description = Review a commit, stage your work block by block and push it without reaching for the mouse in GitComet 0.3.4. Find shortcuts by action or key in the searchable cheat sheet, discard a leftover debug line and commit and push in one go.
    .feature = Explore the keyboard workflow
    .step-1 = Press Ctrl+/ to open the keyboard shortcut cheat sheet. Search by action or by key, then press Esc to close it.
    .step-2 = Select a commit in the graph and press Enter to open its files. Press Enter again to open the diff, then use Down to step through the changes.
    .step-3 = Press Esc to step back to the graph. Press Up to select Uncommitted changes, then Enter to open your working changes.
    .step-4 = Press S to stage the outlined change block. Move through the remaining blocks and stage the changes you want to commit.
    .step-5 = Press U to discard the leftover debug line. The next file opens automatically; discard its unwanted change too.
    .step-6 = Write a commit message and press Ctrl+Shift+Enter to commit and push in one go. Return to the graph to see the commit in sync with origin.

## Review Pull Requests Without a Browser

# Video “Review Pull Requests Without a Browser”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
video-pro-review = Review Pull Requests Without a Browser
    .search-title = Review and merge pull requests from a Git GUI
    .search-description = Review a pull request in GitComet Pro: mark files reviewed, comment on a line, approve and merge without a browser, then see your coding agents.
    .description = Pick up a pull request in GitComet Pro, read it in GitComet’s diff, comment on a line, approve and merge it without opening a browser. Then see your coding agents in History and write a commit message with your own AI.
    .feature = Explore review in GitComet Pro
    .step-1 = Open Explore and select Pull requests. The queue lists the pull requests waiting for your review. Select one to read its description and conversation, then choose Review.
    .step-2 = The pull request’s changed files open in GitComet’s diff. Press R to mark each file reviewed as you read it; the file list shows how many are done.
    .step-3 = Select a line and press C to comment on it. Choose Save as draft to keep the comment on your device until you finish the review, or Comment to post it now.
    .step-4 = Choose Finish review. With every file reviewed and one draft waiting, select Approve and finish. The verdict and the draft go to the forge together; finishing never merges.
    .step-5 = Open the pull request’s Checks tab to confirm the checks passed, then merge it straight from GitComet.
    .step-6 = In History, coding agent sessions appear next to the commits they touch, with their status. Right-click a session to bring it to the front, copy its resume command or open a terminal there.
    .step-7 = Stage a change and use the spark in the commit message box. Its tooltip says what it sends and which provider answers; AI stays off until you switch it on.

## Length

# How long a video is.
# $seconds: a whole number, such as 44.
video-length = { $seconds } seconds
