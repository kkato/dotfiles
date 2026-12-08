# dotfiles

macOS 向けの個人用 dotfiles。

## セットアップ

```bash
git clone https://github.com/kkato/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

## Codex のステータス表示

ディレクトリ・ブランチ・モデル・コンテキスト使用率・トークン数・5時間／週間の利用枠を表示する。
既存の個人設定を維持して表示設定だけ更新する。単独で反映する場合：

```bash
bash scripts/configure-codex-statusline.sh
```

Codex CLI の再起動後に反映される。変更前の設定は `~/.codex/config.toml.statusline-backup` に保存する。
