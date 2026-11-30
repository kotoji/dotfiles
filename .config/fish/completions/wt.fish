function __wt_branches
    set -l locals (git for-each-ref --format='%(refname:short)' refs/heads 2>/dev/null)
    for b in $locals
        printf '%s\tlocal\n' $b
    end
    # リモートブランチ（origin/ を除いた名前）。ローカルと重複するものは除外
    git for-each-ref --format='%(refname:lstrip=3)' refs/remotes 2>/dev/null \
        | string match -v HEAD | sort -u | while read -l b
        contains -- $b $locals; or printf '%s\tremote\n' $b
    end
end

complete -c wt -f -n 'test (count (commandline -opc)) -eq 1' -a '(__wt_branches)'
