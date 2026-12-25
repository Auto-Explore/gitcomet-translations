# KDiff3 comparison: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
compare-kdiff3-page = 可作為 git mergetool 的 KDiff3 替代品 | GitComet
    .description = GitComet 接受 KDiff3 自己的命令列參數，因此不必變更任何指令碼或 Git 設定，就能取代它作為你的 git mergetool 和 difftool。
    .og-title = GitComet 與 KDiff3 比較
    .og-description = 手動對齊行、三方合併和輔助解決衝突，並相容於 KDiff3 的參數，讓現有設定繼續可用。
    .breadcrumb = GitComet 與 KDiff3

# KDiff3 comparison: the small label above the heading.
# origin: ai
compare-kdiff3-kicker = 比較

# KDiff3 comparison: the page heading.
# origin: ai
compare-kdiff3-heading = GitComet 與 KDiff3 比較

# KDiff3 comparison: the introduction under the heading.
# origin: ai
compare-kdiff3-intro = 二十年來，KDiff3 一直是可靠的三方合併工具，它的手動對齊行功能至今仍是其他工具悄悄缺少的。GitComet 保留了這項功能，接受 KDiff3 自己的參數，並在你動手之前就解決顯而易見的衝突。

# KDiff3 comparison: text.
# origin: ai
compare-kdiff3-swap = 換上它

# KDiff3 comparison: text.
# origin: ai
compare-kdiff3-how-resolution-works = 衝突解決的運作方式

# KDiff3 comparison, Swap section: the small label above the section heading.
# origin: ai
compare-kdiff3-swap-kicker = 替換

# KDiff3 comparison, Swap section: the section heading.
# origin: ai
compare-kdiff3-swap-title = 其他一切都不必變更

# KDiff3 comparison, Swap section: the introduction.
# origin: ai
compare-kdiff3-swap-lead = GitComet 接受 KDiff3 和 Meld 的呼叫形式：標籤參數 <code>--L1</code>、<code>--L2</code> 和 <code>--L3</code>，<code>-o</code> 和 <code>--output</code>，以及依位置傳入的路徑。當背後的程式換成 GitComet 時，呼叫 KDiff3 的指令碼和 Git 設定仍可繼續使用。

# KDiff3 comparison, Swap section: the title above a block of commands, and what its Copy button copies.
# origin: ai
compare-kdiff3-swap-register-git = 在 Git 中註冊
    .copy = mergetool 設定命令

# KDiff3 comparison, Swap section: a note.
# origin: ai
compare-kdiff3-swap-note = 這會同時寫入無介面和圖形介面兩個項目，並把 <code>guiDefault</code> 設為 <code>auto</code>：有顯示環境時 Git 開啟視窗，沒有時改用演算法。該命令是冪等的，會備份它取代的所有值，而 <code>gitcomet uninstall</code> 會還原你之前的設定。

# KDiff3 comparison, Kept section: the small label above the section heading.
# origin: ai
compare-kdiff3-kept-kicker = 保留

# KDiff3 comparison, Kept section: the section heading.
# origin: ai
compare-kdiff3-kept-title = 從 KDiff3 延續下來的功能

# KDiff3 comparison, Kept section: a link.
# origin: ai
compare-kdiff3-kept-watch-gitcomet-resolve-merge = 觀看 GitComet 解決一次合併，附文字講解。

# KDiff3 comparison, Kept section: a card, its title and its text.
# origin: ai
compare-kdiff3-kept-manual-line-alignment = 手動對齊行
    .body = <kbd>Ctrl</kbd>+<kbd>Y</kbd> 會對齊你選取的行，用於自動對齊誤判大規模移動的情況。<kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>Y</kbd> 會清除對齊。這就是 KDiff3 的手動差異對齊，也是人們至今仍會選用 KDiff3 的原因。

# KDiff3 comparison, Kept section: a card, its title and its text.
# origin: ai
compare-kdiff3-kept-three-columns-overview = 三欄加概覽
    .body = 基礎版本、本機和遠端並排顯示，邊緣的概覽欄顯示尚未解決的內容在哪裡，這正是 KDiff3 確立的版面配置。

# KDiff3 comparison, Kept section: a card, its title and its text.
# origin: ai
compare-kdiff3-kept-split-join-conflicts = 拆分和合併衝突
    .body = 如果不相關的編輯被放到了一起，可以把一個衝突拆成兩個；如果相鄰的衝突應當一起決定，也可以把它們連起來。

# KDiff3 comparison, Added section: the small label above the section heading.
# origin: ai
compare-kdiff3-added-kicker = 新增

# KDiff3 comparison, Added section: the section heading.
# origin: ai
compare-kdiff3-added-title = 有什麼不同

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-starts-partly-done = 一開啟就已完成一部分
    .body = 兩邊相同、只有一邊變更以及僅空白不同的衝突，在檔案開啟時就會解決。大衝突還可以拆成行層級的小塊，使其乾淨地合併。其餘的都留給你。

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-syntax-highlighting = 語法醒目提示
    .body = 支援程式設計、設定和標記語言，三個來源欄和可編輯的解決結果中都有。

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-undo-across-session = 貫穿整個工作階段的復原
    .body = 整個解決過程都有復原和重做歷史，而不只是你目前所在的文字欄位。

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-not-just-text-conflicts = 不只是文字衝突
    .body = 二進位衝突、保留還是刪除的衝突，以及沒有共同祖先的 add/add 衝突，都有專為該決定設計的檢視。

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-full-git-client-behind = 背後是一個完整的 Git 用戶端
    .body = 如果你需要，它還是一款完整的 Git GUI：歷史、暫存、重定基底、blame 樣樣俱全。<a href="/features/">看看它還能做什麼</a>。

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-tested-against-libgit2 = 用 libgit2 的案例測試
    .body = 合併引擎用 212 個不同的合併案例進行測試，其中大部分移植自 libgit2 自己的測試集。此外，每次變更都會用 Git 的合併測試套件檢驗結果是否一致。

# KDiff3 comparison, Added section: a note.
# origin: ai
compare-kdiff3-added-note = KDiff3 仍是自由軟體，幾乎到處都有套件，而且二十年來的表現久經考驗。如果它對你來說夠用，就沒有急著更換的理由。

# KDiff3 comparison, FAQ section: the section heading.
# origin: ai
compare-kdiff3-faq-title = 關於替換 KDiff3 的問題

# KDiff3 comparison: the section heading.
# origin: ai
compare-kdiff3-try-title = 讓 Git 指向它，然後看看效果。

# KDiff3 comparison: text.
# origin: ai
compare-kdiff3-try-gitcomet-uninstall-puts-everything = <code>gitcomet uninstall</code> 會把一切恢復原樣。

# KDiff3 comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-kdiff3-question-can-gitcomet-replace-kdiff3 = GitComet 可以取代 KDiff3 作為我的 git mergetool 嗎？
    .answer = 可以。執行 gitcomet setup 會把它同時註冊為你的 mergetool 和 difftool，包括圖形和無介面兩種形式，並依據是否有顯示環境在兩者之間選擇。它還接受 KDiff3 的呼叫形式，包括標籤參數 L1、L2 和 L3 以及輸出參數，因此現有的指令碼和 Git 設定不必更動即可繼續使用。

# KDiff3 comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-kdiff3-question-does-gitcomet-have-kdiff3 = GitComet 有 KDiff3 那樣的手動對齊嗎？
    .answer = 有。選取屬於一起的行，按 Ctrl-Y 手動對齊，與 KDiff3 提供的手動差異對齊相同。Ctrl-Shift-Y 會清除所有手動對齊。

# KDiff3 comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-kdiff3-question-what-does-gitcomet-add = 與 KDiff3 相比，GitComet 增加了什麼？
    .answer = 它會在檔案開啟時解決毫無歧義的衝突，而不是把每一個都擺在你面前；支援程式設計、設定和標記語言的語法醒目提示；提供可編輯的解決結果窗格；並且在整個解決過程中都可以復原和重做。

# KDiff3 comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-kdiff3-question-can-gitcomet-merge-without = 沒有圖形工作階段時，GitComet 也能合併嗎？
    .answer = 可以。帶 --auto 參數的 gitcomet mergetool 會解決它能安全解決的內容；檔案完全乾淨時以 0 結束，仍有衝突標記時以 1 結束，因此可用於指令碼和 CI。
