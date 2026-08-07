## dotfiles

`.ssh/config` は管理しない。理由は怖いから。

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

### vim

素の vim を使う場合用の設定。

### ghostty

ghostty は macOS 以外では使わないが、それ以外の環境でも設定ファイルが存在することによる害はないので問題ないです。
一応 `~/.config/ghostty/config` はデフォルトで読まれるはずだが、念のため `ghostty +edit-config` で開かれる設定に次のように書いておくと確実。

```
config-file = ~/.config/ghostty/config
```
