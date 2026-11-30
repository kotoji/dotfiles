function wt --description 'git worktree を作成して tmux ウィンドウで開く'
    if test (count $argv) -ne 1
        echo "usage: wt <branch>" >&2
        return 1
    end
    set -l branch $argv[1]

    # どのワークツリー内から実行してもメイン側を基準にする
    set -l common (git rev-parse --path-format=absolute --git-common-dir 2>/dev/null)
    or begin
        echo "wt: git リポジトリではありません" >&2
        return 1
    end
    set -l main_root (path dirname $common)
    set -l repo (path basename $main_root)
    # feature/foo → feature-foo（ディレクトリが深くならないように）
    set -l dir $HOME/develop/.gitworktrees/(string replace -a / - $branch)/$repo

    if not test -d $dir
        if git show-ref --verify --quiet refs/heads/$branch
            # ローカルブランチあり
            git worktree add $dir $branch; or return
        else if test -n "$(git branch -r --list "*/$branch")"
            # リモートにのみあり → 追跡ブランチを作成（git の DWIM に任せる）
            git worktree add $dir $branch; or return
        else
            # どこにもない → 現在の HEAD から新規作成
            git worktree add -b $branch $dir; or return
        end
    end

    if set -q TMUX
        set -l name (string replace -a / - $branch)
        tmux new-window -c $dir -n $name
        tmux send-keys -t $name 'nvim .' Enter
    else
        cd $dir
    end
end
