# Video “GitComet in 44 Seconds”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-intro = 44 秒瞭解 GitComet
    .search-title = 44 秒瞭解 GitComet：快速 Git GUI 導覽
    .search-description = 用 44 秒瀏覽 GitComet，一款快速的開源 Git GUI：以分頁開啟多個版本庫，找到某個提交，檢閱它的差異，並做一個目的明確的提交。
    .description = 以分頁開啟版本庫和工作區，找到某個提交，檢閱它的變更，並做一個目的明確的提交。這段簡短的導覽示範了在 GitComet 中的日常 Git 工作流程。
    .feature = 瞭解 GitComet 的功能
    .step-1 = 按 Ctrl+N 開啟新視窗。把多個版本庫資料夾拖放到歡迎畫面上，即可以分頁的形式開啟它們。
    .step-2 = 從側邊欄開啟版本庫和連結的工作區。用 Ctrl+Tab 在分頁之間切換。
    .step-3 = 按 Ctrl+F 在日誌中尋找提交，然後選取一個提交來檢閱它的變更。
    .step-4 = 用 Alt+Down 跳到下一處變更，用 F4 跳到下一個檔案。
    .step-5 = 按 Space 暫存一個檔案並繼續。寫好提交訊息，然後按 Ctrl+Enter 提交已暫存的變更。

# Video “Worktrees, Files and Branches”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-worktrees = 工作區、檔案和分支
    .search-title = 在 Git GUI 中使用 Git 工作區、檔案和分支
    .search-description = 在日誌中查看另一個 Git 工作區的未提交變更，複製和重新命名檔案，並建立分支，全程不必離開 GitComet。
    .description = 在日誌中查看另一個工作區的未提交變更，在側邊欄中複製並重新命名一個檔案，然後建立並簽出一個分支，全程不必離開 GitComet。
    .feature = 瞭解日常工作流程
    .step-1 = 在日誌中選取 Worktree changes，即可查看連結的工作區中未提交的檔案，不必開啟另一個分頁。
    .step-2 = 用 Alt+Down 逐一查看差異中的變更。
    .step-3 = 開啟 Files 側邊欄，選取一個檔案，按 Ctrl+D 複製它。直接在原位重新命名副本。
    .step-4 = 按 Ctrl+P 開啟命令選擇區，選擇建立分支的命令。
    .step-5 = 在選取 Checkout 的情況下輸入新分支名稱，然後按 Enter 建立該分支並切換過去。

# Video “Travel Through Your History”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-history = 穿越你的歷史
    .search-title = 還原一次 Git 合併並以視覺方式瀏覽歷史
    .search-description = 在 GitComet 中切換 Git 歷史檢視，在保留歷史的同時還原一次錯誤的合併，並從較早的發行版本建立 hotfix 分支。
    .description = 選擇一種歷史檢視，在保留歷史的同時還原一次錯誤的合併，並從較早的發行版本建立 hotfix 分支。GitComet 還會直接在日誌中顯示另一個工作區的變更。
    .feature = 瞭解歷史和比較
    .step-1 = 把歷史模式改為 First-parent 可沿主線查看，改為 Merges only 可檢查合併，改為 All branches 可查看更完整的圖。
    .step-2 = 選取那次錯誤的合併，按 R 還原它。選擇屬於 main 的父提交作為要保留的主線。
    .step-3 = 確認還原。GitComet 會建立一個新提交來復原該合併的變更，同時保持之前的歷史不變。
    .step-4 = 以右鍵按一下較早發行版本的某個提交，選擇 Create branch from this commit。為 hotfix 分支命名並簽出它。
    .step-5 = 在日誌中選取另一個工作區的變更，不必切換分頁即可查看其中進行到一半的工作。

# Video “Merge Conflicts, Solved”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-merge = 合併衝突，迎刃而解
    .search-title = 以視覺方式解決 Git 合併衝突
    .search-description = GitComet 會替你解決毫無歧義的 Git 合併衝突，其餘的由你選擇一邊或保留兩邊，然後再提交。
    .description = 解決一次有兩個衝突檔案的 Git 合併。GitComet 處理毫無歧義的衝突，其餘的由你選擇一邊或保留雙方變更，然後提交結果。
    .feature = 瞭解合併工具
    .step-1 = 把功能分支合併到 main。GitComet 會顯示仍有衝突的檔案。
    .step-2 = 開啟第一個檔案。其中毫無歧義的衝突已經解決；檢查輸出，然後儲存並暫存它。
    .step-3 = 開啟剩下的衝突檔案。對照解決後的輸出，查看基礎版本、本機和遠端版本。
    .step-4 = 按 C 為目前的衝突採用遠端一邊。按 Shift+F3 跳到下一個衝突，然後按 D 保留兩邊。
    .step-5 = 檢查合併後的結果，儲存並暫存該檔案，然後提交這次合併。

# Video “Rewrite History, Cleanly”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-rebase = 乾淨俐落地改寫歷史
    .search-title = Git 互動式重定基底：壓縮、重排、改寫訊息
    .search-description = 在 GitComet 中用互動式重定基底整理分支：自動壓縮 fixup 提交，拖曳提交來重新排序，並改寫含糊的提交訊息。
    .description = 用 GitComet 的互動式重定基底編輯器整理分支。把 fixup 提交併入它們的目標提交，重新排列其餘提交，並替換一則含糊的提交訊息，然後完成重定基底。
    .feature = 瞭解歷史改寫
    .step-1 = 從提交動作選單為功能分支開啟互動式重定基底。
    .step-2 = 用 autosquash 把 fixup 提交併入它們所修正的提交。在編輯器中檢查得到的順序。
    .step-3 = 把提交拖曳成你希望它們在分支歷史中出現的順序。
    .step-4 = 對含糊的提交訊息選擇 Reword，然後繼續重定基底。出現提示時輸入一則清楚的訊息並儲存。
    .step-5 = 查看完成後的分支歷史，確認提交的順序和訊息都符合預期。

# Video “Stage Only What Matters”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-staging = 只暫存重要的內容
    .search-title = 在 Git 中暫存單獨的行（部分暫存）
    .search-description = 在 GitComet 中只暫存檔案裡你想要的行，捨棄一行除錯程式碼，就地修正一個錯字，然後分別提交每處變更。
    .description = 把一個檔案中的多處編輯變成目的明確的提交。選取並只暫存那處修正，捨棄一行除錯程式碼，直接在 GitComet 中改掉剩下的錯字，然後提交其餘內容。
    .feature = 瞭解行層級暫存
    .step-1 = 在差異中選取屬於這處修正的變更行，並只暫存這些行。
    .step-2 = 捨棄遺留的除錯程式碼行，同時保留其他需要的編輯。
    .step-3 = 為已暫存的修正寫一則訊息，然後按 Ctrl+Enter 單獨提交它。
    .step-4 = 按 Alt+E 就地編輯剩下的錯字。按 Ctrl+S 儲存檔案並返回差異檢視。
    .step-5 = 按 Space 暫存剩餘的變更，然後單獨提交。現在歷史中有兩個目的明確的提交。

# Video “Pick the Fix, Leave the Rest”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-cherry-pick = 只挑修正，其餘留下
    .search-title = 在 GUI 中進行 Git 揀選和壓縮提交
    .search-description = 在 GitComet 中把功能分支上的一處修正揀選到 main，然後在推送前把兩個未推送的提交壓縮成一個。
    .description = 把功能分支上的一處修正帶到 main，而不合併該分支的其餘部分。然後在推送前把兩個未推送的提交壓縮成一個提交。
    .feature = 瞭解揀選和壓縮
    .step-1 = 將 main 標記為比較對象，然後用功能分支與它比較，找出你需要的修正。
    .step-2 = 在簽出 main 的情況下，以右鍵按一下該修正提交並選擇 Cherry-pick。只有這個提交的變更會進入 main。
    .step-3 = 檢查 main 上的新提交和另一個未推送的提交。
    .step-4 = 按住 Shift 選取這兩個提交，開啟它們的動作選單，選擇 Squash 2 commits。
    .step-5 = 檢查合併後的訊息並完成壓縮。選取的變更現在是一個提交，可以推送了。

# Video “Make It Yours”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-themes = 打造你自己的樣子
    .search-title = Git GUI 的主題、文字大小和工作空間
    .search-description = 變更文字大小，在 31 款內建主題之間切換，並為每個 GitComet 工作空間設定自己的外觀。變更會在你工作時即時生效。
    .description = 調整文字大小，在 GitComet 的內建主題之間切換，並開啟另一個有自己外觀的工作空間。主題變更會在你工作時立即生效。
    .feature = 瞭解主題和個人化
    .step-1 = 按 Ctrl+, 開啟 Settings，選擇 Appearance。
    .step-2 = 調整介面文字大小，讓應用程式讀起來更舒適。
    .step-3 = 從本影片中展示的 31 款內建主題中選擇。選擇主題時，應用程式會隨之更新。
    .step-4 = 按 Ctrl+Shift+R 開啟版本庫和工作空間切換器，然後選擇另一個工作空間。
    .step-5 = 可以看到每個工作空間都保留自己的主題，讓兩個工作環境更容易區分。

# Video “Borrow Changes, Commit Later”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-apply-changes = 先借用變更，稍後再提交
    .search-title = 從另一個 Git 分支複製檔案，不必提交
    .search-description = 從另一個 Git 分支帶來選取的檔案，而不帶來它的提交。GitComet 會暫存它們，讓你在提交前先檢閱。
    .description = 套用另一個分支中選取的檔案，而不帶來它的提交。GitComet 會把選取的變更暫存到你目前的分支上，讓你在建立提交前先檢閱。
    .feature = 瞭解版本庫動作
    .step-1 = 在簽出 main 的情況下，把功能分支與 main 比較，查看哪些檔案不同。
    .step-2 = 按住 Ctrl 點選你想帶過來的已變更檔案，其他檔案保持未選取。
    .step-3 = 選擇 Apply changes。當詢問是否提交已套用的變更時，選擇 No。
    .step-4 = 回到工作區。選取的變更已暫存在 main 上，並沒有建立新的提交。
    .step-5 = 檢閱已暫存的差異，視需要調整變更，準備好後再提交。

# Video “Diffs You Can Actually Read”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-diffs = 真正看得懂的差異
    .search-title = Git 中的 Markdown、Mermaid 和圖片差異
    .search-description = 在 GitComet 中並排檢閱算繪後的 Markdown、Mermaid 圖、表格和圖片變更，也可以切換回原始文字。
    .description = 在 GitComet 中檢閱算繪後的 Markdown、Mermaid 圖、表格和圖片變更。並排比較前後版本，需要查看確切編輯時再切換回原始文字。
    .feature = 瞭解差異和預覽工具
    .step-1 = 在差異中開啟一個已變更的 Markdown 文件。預覽會算繪該文件，包括表格和 Mermaid 圖。
    .step-2 = 按 Alt+S 並排比較算繪後的前後版本。
    .step-3 = 切換到原始文字，查看 Markdown 和圖表語法的確切變更。
    .step-4 = 開啟已變更的 SVG 圖片，並排直觀地比較兩個版本。

# Video “Diff the Code, Not the Lines”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-difftastic = 比較程式碼，而不是比較行
    .search-title = Git GUI 內建的 Difftastic 結構化差異
    .search-description = GitComet 內建 Difftastic 結構化差異：看到的是變更的詞元而不是整行，並能識別僅格式不同的變更。不必額外安裝。
    .description = 用 GitComet 0.3.1 內建的 Difftastic 比較程式碼結構。查看被包裹的元件中變更了哪些詞元，在重新排版的 HTML 中找出一處編輯，並識別僅格式不同的變更。分割檢視和內嵌檢視均可使用，不必額外安裝。
    .feature = 瞭解 GitComet 中的 Difftastic
    .step-1 = 在逐行差異中開啟已變更的 TSX 元件。新的包裹層和縮排變化使元件的大部分都被標記為已變更。
    .step-2 = 開啟差異檢視器的齒輪選單，在 Diff engine 下選擇 Difftastic。現在醒目提示集中在變更的詞元上，未變更的程式碼依然清晰可讀。
    .step-3 = 開啟重新排版的 HTML 檔案。在一片換行變化中，Difftastic 突顯了密碼最小長度從 8 改為 12。
    .step-4 = 開啟重新排版的價格格式化函式。GitComet 回報「No syntactic changes; text differs」，並可用 Show line changes 查看文字編輯。
    .step-5 = 按 Ctrl+, 開啟 Settings，選擇 Diff，在 Diff engine 下選擇 Difftastic，把它設為預設。它在分割檢視和內嵌檢視中都能使用。

# Video “Don’t Miss What’s New, Fetch Automatically”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-auto-fetch = 自動抓取，不錯過任何新內容
    .search-title = 為每個開啟的版本庫自動 git fetch
    .search-description = 開啟自動抓取後，GitComet 會在背景抓取每個開啟的版本庫，新提交會顯示在各個分頁上。
    .description = 開啟自動抓取後，GitComet 會在背景抓取每個開啟的版本庫，新提交會顯示在各個分頁上。GitComet 0.3.3 還能讓你修正較早的提交訊息、隱藏遠端、讓歷史聚焦於某個分支，以及在工作區中開啟分支。
    .feature = 瞭解版本庫動作
    .step-1 = 按 Ctrl+, 開啟 Settings，選擇 Remotes，並開啟 Automatically fetch repositories。設定兩次抓取之間等待多少分鐘。
    .step-2 = GitComet 會在背景抓取每個開啟的版本庫，但不會拉取。每個版本庫分頁顯示傳入提交的數量，側邊欄顯示 main 落後和領先多少。
    .step-3 = 選取三個提交之前的那個提交，按一下 Commit details 中的鉛筆圖示。修正訊息中的錯字，按 Ctrl+Enter 更新該提交。
    .step-4 = 以右鍵按一下側邊欄中的一個遠端，選擇 Hide from history graph。它的分支將不再出現在歷史中。
    .step-5 = 以右鍵按一下一個分支並選擇 Focus，只顯示它的歷史。Stop focus 會恢復完整的圖。
    .step-6 = 以右鍵按一下一個分支並選擇 Open in new worktree，然後按 Enter 新增它。對於已在某個工作區中簽出的分支，選擇 Open worktree 可直接跳到它的分頁。

# Video “Keep Your Hands on the Keyboard”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-keyboard = 雙手不離鍵盤
    .search-title = Git 鍵盤快速鍵：檢閱、暫存和推送
    .search-description = 在 GitComet 0.3.4 中用鍵盤快速鍵檢閱提交、逐塊暫存變更，並提交和推送。在可搜尋的速查表中找到任何快速鍵。
    .description = 在 GitComet 0.3.4 中，不碰滑鼠就能檢閱提交、逐塊暫存工作並推送。在可搜尋的速查表中依動作或按鍵尋找快速鍵，捨棄一行遺留的除錯程式碼，並一次完成提交和推送。
    .feature = 瞭解鍵盤工作流程
    .step-1 = 按 Ctrl+/ 開啟鍵盤快速鍵速查表。依動作或按鍵搜尋，然後按 Esc 關閉它。
    .step-2 = 在圖中選取一個提交，按 Enter 開啟它的檔案。再按 Enter 開啟差異，然後用 Down 逐一查看變更。
    .step-3 = 按 Esc 返回到圖。按 Up 選取 Uncommitted changes，然後按 Enter 開啟你工作中的變更。
    .step-4 = 按 S 暫存帶外框線的變更區塊。繼續瀏覽其餘的區塊，暫存你想提交的變更。
    .step-5 = 按 U 捨棄遺留的除錯程式碼行。下一個檔案會自動開啟；把其中不需要的變更也捨棄。
    .step-6 = 寫好提交訊息，按 Ctrl+Shift+Enter 一次完成提交和推送。回到圖中，可以看到該提交已與 origin 同步。

# Video “Review Pull Requests Without a Browser”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-pro-review = 不用瀏覽器也能審查 pull request
    .search-title = 在 Git GUI 中審查並合併 pull request
    .search-description = 在 GitComet Pro 中審查 pull request：將檔案標記為已檢閱，在某一行上評論，核准並合併，全程不用瀏覽器，還能查看你的程式開發代理。
    .description = 在 GitComet Pro 中選取一個 pull request，在 GitComet 的差異中閱讀它，在某一行上評論，核准並合併，全程不必開啟瀏覽器。然後在 History 中查看你的程式開發代理，並用你自己的 AI 撰寫提交訊息。
    .feature = 瞭解 GitComet Pro 中的審查
    .step-1 = 開啟 Explore 並選擇 Pull requests。佇列會列出等待你審查的 pull request。選取一個來閱讀它的描述和對話，然後選擇 Review。
    .step-2 = Pull request 中變更的檔案會在 GitComet 的差異中開啟。邊讀邊按 R 將檔案標記為已檢閱；檔案清單會顯示已完成多少。
    .step-3 = 選取一行並按 C 發表評論。選擇 Save as draft 可把評論保存在你的裝置上，直到你完成審查；選擇 Comment 則立即發布。
    .step-4 = 選擇 Finish review。在所有檔案都已檢閱、還有一則草稿等待時，選擇 Approve and finish。審查結論和草稿會一起傳送到程式碼託管平台；完成審查絕不會觸發合併。
    .step-5 = 開啟該 pull request 的 Checks 分頁，確認檢查已通過，然後直接在 GitComet 中合併它。
    .step-6 = 在 History 中，程式開發代理工作階段顯示在它們所涉及的提交旁邊，並帶有狀態。以右鍵按一下一個工作階段，可以把它切換到前景、複製它的繼續命令，或在那裡開啟終端機。
    .step-7 = 暫存一處變更，並使用提交訊息框中的火花圖示。它的工具提示會說明傳送什麼內容、由哪家供應商回答；在你開啟之前，AI 一直處於關閉狀態。

# How long a video is.
# $seconds: a whole number, such as 44.
# origin: ai
video-length = { $seconds } 秒
