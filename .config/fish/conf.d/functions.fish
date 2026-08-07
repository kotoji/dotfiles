function vim
    command nvim $argv
end

function vi
    command vim $argv
end

function gwt
    set -l GIT_CDUP_DIR (git rev-parse --show-cdup)
    git worktree add {$GIT_CDUP_DIr}git-worktrees/{$argv[-1]} $argv
end

function claude-bedrock
    set -lx AWS_REGION ap-northeast-1
    set -lx AWS_PROFILE default
    set -lx CLAUDE_CODE_USE_BEDROCK 1
    set -lx ANTHROPIC_OPUS_MODEL 'global.anthropic.claude-sonnet-5'
    command claude $argv
end

function opencode
    set -lx AWS_REGION ap-northeast-1
    command opencode $argv
end

function git-bloblessify
    # https://qiita.com/irgaly/items/0aace5cbd44aa4220733
    git repack -ad --filter=blob:none -filter-to=pack --no-write-bitmap-index
    git config remote.origin.promisor true
    git config remote.origin.partialclonefilter blob:none
    echo 'exec `rm pack-*.idx pack-*.pack pack-*.rev` yourself'
end
