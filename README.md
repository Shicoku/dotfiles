# dotfiles

## Features

- Git の共通設定
- PowerShell / Bash / Zsh の設定
- 共通エイリアス・便利関数
- Zed のエディタ設定
- Windows Terminal の設定
- Oh My Posh / Starship のプロンプト設定
- Nerd Font の自動インストール
- Zsh の便利なプラグイン
- セットアップスクリプトによる設定の自動適用
- 既存設定の自動バックアップ
- シンボリックリンクによる設定ファイルの一元管理

## Supported environments

| Environment  | Shell      | Terminal         | Prompt     | Status |
| ------------ | ---------- | ---------------- | ---------- | ------ |
| Windows      | PowerShell | Windows Terminal | Oh My Posh | 対応   |
| WSL          | Bash / Zsh | 任意             | Starship   | 対応   |
| Raspberry Pi | Zsh        | 任意             | Starship   | 対応   |

## Managed tools

| Tool             | Configuration     |
| ---------------- | ----------------- |
| Git              | `.gitconfig`      |
| PowerShell       | Profile           |
| Bash             | `.bashrc`         |
| Zsh              | `.zshrc`          |
| Windows Terminal | `settings.json`   |
| Oh My Posh       | `custom.omp.json` |
| Starship         | `starship.toml`   |
| Zed              | Settings / Keymap |
| Nerd Font        | JetBrainsMono NFM |

## Installation

### Windows

#### 1. リポジトリのクローン

```powershell
git clone https://github.com/Shicoku/dotfiles.git
cd dotfiles
```

#### 2. 必要な環境の準備

以下を事前に用意してください。

- [Git](https://git-scm.com/)
- [Windows Terminal](https://github.com/microsoft/terminal)
- [WinGet](https://learn.microsoft.com/windows/package-manager/winget/)

[Zed](https://zed.dev/) は任意です。

PowerShell 7、Oh My Posh、JetBrainsMono Nerd Font はセットアップスクリプトで自動的にインストールされます。

#### 3. Windows の開発者モードを有効にする

シンボリックリンクの作成に必要です。

Windows の設定から開発者モードを有効にしてください。

#### 4. セットアップスクリプトの実行

```powershell
.\scripts\install-windows.ps1
```

セットアップスクリプトによって、以下が自動的に適用されます。

- PowerShell 7 のインストール
- Oh My Posh のインストール
- JetBrainsMono Nerd Font のインストール
- Git の共通設定
- PowerShell 7 Profile の登録
- Zed の設定
- Windows Terminal の設定

#### 5. Windows Terminal の再起動

設定を反映するため、Windows Terminal を再起動してください。

PowerShell 7 を起動し、Oh My Posh のプロンプトと JetBrainsMono Nerd Font が正しく表示されることを確認してください。

### Linux / WSL / Raspberry Pi

#### 1. リポジトリのクローン

```bash
git clone https://github.com/Shicoku/dotfiles.git ~/dotfiles
cd ~/dotfiles
```

#### 2. Zsh のインストール

```bash
sudo apt update
sudo apt install zsh -y
```

インストールを確認します。

```bash
zsh --version
```

#### 3. Zsh プラグインのインストール

以下のプラグインを使用します。

| Plugin                  | Description                            |
| ----------------------- | -------------------------------------- |
| zsh-autosuggestions     | コマンド履歴などをもとに入力候補を表示 |
| zsh-syntax-highlighting | コマンドの構文を色分けして表示         |

APT からインストールします。

```bash
sudo apt install zsh-autosuggestions zsh-syntax-highlighting -y
```

#### 4. Starship のインストール

公式インストールスクリプトを使用します。

```bash
curl -sS https://starship.rs/install.sh | sh
```

インストールを確認します。

```bash
starship --version
```

#### 5. デフォルトシェルの変更

Zsh をデフォルトのシェルに設定します。

```bash
chsh -s "$(which zsh)"
```

変更を反映するため、一度ログアウトして再接続してください。

現在のログインシェルは以下で確認できます。

```bash
echo $SHELL
```

#### 6. dotfiles の適用

```bash
cd ~/dotfiles
bash scripts/install-linux.sh
```

※ セットアップスクリプトは Bash で実行してください。Zsh から実行する場合も `bash` コマンドを使用します。

#### 7. 設定の再読み込み

Zsh を使用している場合：

```zsh
source ~/.zshrc
```

Bash の場合：

```bash
source ~/.bashrc
```

Starship のプロンプトと Zsh プラグインが有効になっていることを確認してください。

## Backup

セットアップ時に既存の設定ファイルが存在する場合、上書きせずにバックアップを作成します。

バックアップ先：

```text
~/.dotfiles-backup/
```

Windows・Linux ともに同じディレクトリ名を使用します。

バックアップされた設定は、必要に応じて手動で復元できます。

## Notes

- Git のユーザー名やメールアドレスなど、個人環境に依存する設定は各環境で管理します。
- API キー、トークン、パスワードなどの機密情報はリポジトリに含めないでください。
- シンボリックリンクを使用するため、セットアップ先の環境に応じた権限や設定が必要です。
- Windows のセットアップでは PowerShell 7、Oh My Posh、JetBrainsMono Nerd Font を自動インストールします。
- Linux 系の環境では Starship を使用します。
- Zsh のプラグインは OS のパッケージマネージャーから別途インストールする必要があります。
- 設定ファイルの変更は、各ツールの動作に影響する場合があります。

---

Personal dotfiles by [Shicoku](https://github.com/Shicoku).
