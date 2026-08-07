## dotfiles

`.ssh/config` は管理しない (怖いので)

## 使い方

以下のコマンドでシンボリックリンクを作成する
(既に存在する場合は上書きしない)

```
$ ./install.sh
```

## メモ

### fish

環境変数設定はホストごとに`.config/fish/conf.d/template/env.fish.<hostname>`という名前で分けて管理する。  
インストール時に`.config/fish/conf.d/env.fish`へシンボリックリンクが張られる。  
(ホストごとの設定ファイルが存在しない場合は空のファイルを作成したあとでシンボリックリンクを張る。)  
`env.fish.<hostname>`はwebhook URL等の秘密情報を含みうるため`.gitignore`で除外している。書き方の参考には`.config/fish/conf.d/template/env.fish.example`を見ること。

### git

`~/.config/git/config.user` を作成する必要がある。  
ユーザー設定はここに書く。

### SpaceVim

NeoVim で使う (vim では使わない)。
SpaceVim 自体は別途導入する必要がある、念の為。

### IntelliJ IDEA


### vim
vim は NeoVim w/ SpaceVim を使いたくないとき用。

### ghostty

macOS 以外では使わないが、それ以外の環境で設定ファイルが存在しても問題ないので OK です。
