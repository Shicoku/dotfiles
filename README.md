# dotfiles

Git、シェル、ターミナル、エディタの設定を管理するリポジトリです。セットアップスクリプトは設定ファイルをシンボリックリンクし、既存ファイルがあれば `~/.dotfiles-backup/` に退避します。

## 対応環境

- Windows: PowerShell 7、Windows Terminal、任意で Zed
- Linux / WSL / Raspberry Pi: Bash または Zsh

## インストール

### Windows

Git、Windows Terminal、WinGet を用意してから実行します。Zed の設定が不要なら、Zed のインストールは省略できます。

```powershell
git clone https://github.com/Shicoku/dotfiles.git
cd dotfiles
.\scripts\install-windows.ps1
```

スクリプトは PowerShell 7、Oh My Posh、JetBrainsMono Nerd Font を必要に応じてインストールし、Git、PowerShell、Windows Terminal、Zed の設定を適用します。シンボリックリンクの作成には Windows の開発者モードを有効にしてください。完了後、Windows Terminal を再起動します。

### Linux / WSL / Raspberry Pi

```bash
git clone https://github.com/Shicoku/dotfiles.git ~/dotfiles
cd ~/dotfiles
bash scripts/install-linux.sh
```

スクリプトは Git、curl、unzip、Oh My Posh を必要に応じてインストールし、Bash・Zsh・Oh My Posh の設定を適用します。Zsh を使う場合は、事前に Zsh と以下のプラグインをインストールしてください。

```bash
sudo apt update
sudo apt install zsh zsh-autosuggestions zsh-syntax-highlighting -y
chsh -s "$(which zsh)"
```

再ログイン後、必要に応じて `exec zsh` または `exec bash` でシェルを再起動します。

## メモ

- Git のユーザー名・メールアドレスなど個人環境に依存する設定は、このリポジトリでは管理しません。
- API キーやパスワードなどの機密情報は登録しないでください。

Personal dotfiles by [Shicoku](https://github.com/Shicoku).
