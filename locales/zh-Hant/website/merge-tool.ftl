# Merge tool page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
merge-tool-page = Git 合併工具和差異工具 | GitComet
    .description = 一款三方合併工具：顯而易見的衝突替你解決，並可作為 git mergetool 和 git difftool 直接取代 KDiff3 和 Meld。
    .og-title = GitComet 合併工具
    .og-description = 輔助的三方衝突解決、手動對齊行，以及可直接替換的 git mergetool 和 difftool，還能在 CI 中以無介面方式執行。
    .breadcrumb = 合併工具

# Merge tool page: the page heading.
# origin: ai
merge-tool-heading = 為真正需要你的衝突打造的 Git 合併工具

# Merge tool page: the introduction under the heading.
# origin: ai
merge-tool-intro = 空白變了位置；一方有變更而另一方沒有；同樣的編輯出現了兩次。GitComet 在開啟檔案的那一刻就會解決這些衝突，只把真正需要決定的留給你。

# Merge tool page: text.
# origin: ai
merge-tool-use-as-mergetool = 把它當成你的 mergetool

# Merge tool page: text.
# origin: ai
merge-tool-how-resolution-works = 衝突解決的運作方式

# Merge tool page: a name for screen readers.
# origin: ai
merge-tool-shot-merge-conflict-demonstration-label = 合併衝突示範

# Merge tool page, Resolution section: the small label above the section heading.
# origin: ai
merge-tool-resolver-kicker = 解決衝突

# Merge tool page, Resolution section: the section heading.
# origin: ai
merge-tool-resolver-title = 是輔助，而不是全自動

# Merge tool page, Resolution section: the introduction.
# origin: ai
merge-tool-resolver-lead = 開啟有衝突的檔案時，GitComet 會對它套用一小組規則。每條規則只在結果毫無歧義時才生效，因此它做出的選擇與你自己會做的一樣。

# Merge tool page, Resolution section: a card, its title and its text.
# origin: ai
merge-tool-resolver-identical-sides = 兩邊相同
    .body = 兩個分支做了同樣的變更，沒有什麼需要選擇。

# Merge tool page, Resolution section: a card, its title and its text.
# origin: ai
merge-tool-resolver-only-one-side-changed = 只有一邊變更
    .body = 一個分支仍與共同祖先一致，另一個分支有變動。無論來自哪一邊，答案就是那處變更。

# Merge tool page, Resolution section: a card, its title and its text.
# origin: ai
merge-tool-resolver-split-into-smaller-chunks = 拆分為更小的區塊
    .body = 把一個大衝突拆成行層級的小塊，其中不再衝突的部分會自動合併。

# Merge tool page, Resolution section: a note.
# origin: ai
merge-tool-resolver-note = 其餘的一切都保持未解決狀態，等你來決定。

# Merge tool page, Controls section: the small label above the section heading.
# origin: ai
merge-tool-controls-kicker = 操作

# Merge tool page, Controls section: the section heading.
# origin: ai
merge-tool-controls-title = 其餘的由你決定

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-three-columns-output = 三欄加輸出
    .body = 基礎版本、本機和遠端並排顯示，解決後的結果在下方可編輯的窗格中。各行彼此對齊，所以三欄中比較的是同一行。按一下即可切換到雙方檢視。

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-pick-side-both = 選一邊，或兩邊都要
    .body = 按 <kbd>A</kbd>、<kbd>B</kbd>、<kbd>C</kbd> 和 <kbd>D</kbd> 分別採用基礎版本、我方 (ours)、對方 (theirs) 或兩者。可以把一種選擇一次套用到所有剩餘衝突，也可以用本次工作階段自己的復原歷史撤回單一決定。

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-jump-what-unresolved = 跳到尚未解決的地方
    .body = <kbd>Shift</kbd>+<kbd>F2</kbd> 和 <kbd>Shift</kbd>+<kbd>F3</kbd> 會跳過所有已經處理好的內容。側邊的概覽欄顯示剩餘工作在哪裡。

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-align-lines-by-hand = 手動對齊行
    .body = 當自動對齊誤判了一次大規模移動時，選取屬於一起的行，然後按 <kbd>Ctrl</kbd>+<kbd>Y</kbd>，與 KDiff3 提供的手動差異對齊相同。用 <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>Y</kbd> 清除所有對齊。

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-split-join-conflicts = 拆分和合併衝突
    .body = 如果工具把不相關的編輯放到了一起，可以把一個衝突拆成兩個；如果相鄰的衝突應當一起決定，也可以把它們連起來。

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-not-just-text = 不只是文字
    .body = 二進位衝突、保留還是刪除的衝突，以及沒有共同祖先的 add/add 衝突，都有專為該決定設計的檢視，而不是滿畫面的標記。

# Merge tool page, Setup section: the small label above the section heading.
# origin: ai
merge-tool-setup-kicker = 設定

# Merge tool page, Setup section: the section heading.
# origin: ai
merge-tool-setup-title = 直接取代 KDiff3 和 Meld

# Merge tool page, Setup section: the introduction.
# origin: ai
merge-tool-setup-lead = 一條命令就能把 GitComet 同時註冊為你的 <code>git mergetool</code> 和 <code>git difftool</code>。它會寫入一個無介面項目和一個圖形介面項目，並把 <code>guiDefault</code> 設為 <code>auto</code>：有顯示環境時 Git 使用視窗，沒有時使用演算法。

# Merge tool page, Setup section: the title above a block of commands, and what its Copy button copies.
# origin: ai
merge-tool-setup-configure-git = 設定 Git
    .copy = mergetool 設定命令

# Merge tool page, Setup section: a note.
# origin: ai
merge-tool-setup-note = 加上 <code>--local</code> 可只設定目前的版本庫，加上 <code>--dry-run</code> 可只印出命令而不執行。設定是冪等的，並會備份它取代的所有值。

# Merge tool page, Setup section: the title above a block of commands, and what its Copy button copies.
# origin: ai
merge-tool-setup-undo = 復原設定
    .copy = mergetool 解除安裝命令

# Merge tool page, Setup section: a note.
# origin: ai
merge-tool-setup-note-2 = 解除安裝會還原你之前的設定，並且不會動你自己變更過的任何設定。

# Merge tool page, Setup section: a card, its title and its text.
# origin: ai
merge-tool-setup-existing-scripts-keep-working = 現有指令碼繼續可用
    .body = GitComet 接受 KDiff3 和 Meld 的參數形式：標籤參數 <code>--L1</code>、<code>--L2</code> 和 <code>--L3</code>，<code>-o</code> 和 <code>--output</code>，以及依位置傳入的路徑。

# Merge tool page, Setup section: a card, its title and its text.
# origin: ai
merge-tool-setup-works-without-display = 沒有顯示環境也能運作
    .body = <code>gitcomet mergetool --auto</code> 會解決它能安全解決的內容；檔案完全乾淨時以 0 結束，仍有標記時以 1 結束。可用於指令碼或 CI 作業。

# Merge tool page, Setup section: a card, its title and its text.
# origin: ai
merge-tool-setup-configurable-match-team = 可依團隊習慣設定
    .body = 衝突標記可採用 <code>merge</code>、<code>diff3</code> 或 <code>zdiff3</code> 樣式，差異演算法可選 Myers 或 histogram，標記長度也由你決定。

# Merge tool page, Correctness section: the small label above the section heading.
# origin: ai
merge-tool-correctness-kicker = 正確性

# Merge tool page, Correctness section: the section heading.
# origin: ai
merge-tool-correctness-title = 合併工具必須正確

# Merge tool page, Correctness section: the introduction.
# origin: ai
merge-tool-correctness-lead = 只有值得信任，輔助解決才有意義。GitComet 的合併引擎用 212 個不同的合併案例進行測試，其中大部分移植自 <a class="feature-inline-link" href="https://github.com/libgit2/libgit2" target="_blank" rel="noreferrer noopener">libgit2</a> 自己的合併測試集。

# Merge tool page, Correctness section: a card, its title and its text.
# origin: ai
merge-tool-correctness-parity-git = 與 Git 結果一致
    .body = 每次變更時，持續整合都會用 Git 自己的合併測試套件檢驗 GitComet 的合併輸出。

# Merge tool page, Correctness section: a card, its title and its text.
# origin: ai
merge-tool-correctness-end-end-tool-tests = 端對端工具測試
    .body = 另有一個作業透過真實的 <code>git mergetool</code> 和 <code>git difftool</code> 呼叫來驅動 GitComet。

# Merge tool page, Correctness section: a card, its title and its text.
# origin: ai
merge-tool-correctness-regression-corpus = 迴歸測試集
    .body = 每個 pull request 都會執行整套測試範例，因此昨天正確的解決結果今天依然正確。

# Merge tool page, FAQ section: the section heading.
# origin: ai
merge-tool-faq-title = 關於將它當成合併工具的問題

# Merge tool page: the section heading.
# origin: ai
merge-tool-try-title = 把它設為你的 mergetool。

# Merge tool page: text.
# origin: ai
merge-tool-try-then-find-out-next = 然後在下一次衝突時看看，有多少其實根本不需要你過目。

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-can-i-use-gitcomet = 我可以把 GitComet 當成 git mergetool 嗎？
    .answer = 可以。執行 gitcomet setup 會把 GitComet 同時註冊為無介面和圖形介面的 mergetool 與 difftool，並將 guiDefault 設為 auto：有顯示環境時 Git 選擇圖形版本，否則選擇無介面版本。該命令是冪等的，gitcomet uninstall 會還原你之前的設定。

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-gitcomet-drop-replacement-kdiff3 = GitComet 可以直接取代 KDiff3 或 Meld 嗎？
    .answer = 可以。GitComet 接受 KDiff3 和 Meld 的呼叫形式，包括標籤參數 L1、L2 和 L3、輸出參數以及位置參數，因此現有的指令碼和 Git 設定可以繼續使用。

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-does-merge-tool-resolve = 合併工具會自動解決衝突嗎？
    .answer = 開啟有衝突的檔案時，GitComet 會套用一小組保守的規則：兩邊相同、相對於共同祖先只有一邊變更，以及僅空白不同。它還可以把一個大衝突拆成更小的行層級區塊，使其能夠乾淨地合併。凡是它沒有把握的，都會留給你決定。

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-can-gitcomet-merge-without = 沒有圖形工作階段時，GitComet 也能合併嗎？
    .answer = 可以。mergetool 命令有 --auto 模式，會解決它能解決的內容；檔案完全解決時以狀態 0 結束，仍有衝突標記時以 1 結束，因此可用於指令碼和 CI。
