# dotfiles

## Features

- Git の共通設定
- PowerShell / Bash / Zsh の設定
- 共通エイリアス・便利関数
- Zed のエディタ設定
- Starship のプロンプト設定
- Zsh の便利なプラグイン
- セットアップスクリプトによる設定の自動適用
- 既存設定の自動バックアップ
- シンボリックリンクによる設定ファイルの一元管理

## Supported environments

| Environment  | Shell      | Status |
| ------------ | ---------- | ------ |
| Windows      | PowerShell | 対応   |
| WSL          | Bash / Zsh | 対応   |
| Raspberry Pi | Zsh        | 対応   |

## Managed tools

| Tool       | Configuration     |
| ---------- | ----------------- |
| Git        | `.gitconfig`      |
| PowerShell | Profile           |
| Bash       | `.bashrc`         |
| Zsh        | `.zshrc`          |
| Starship   | `starship.toml`   |
| Zed        | Settings / Keymap |

## Installation

### Windows

1. リポジトリをクローンします。

   ```powershell
   git clone https://github.com/Shicoku/dotfiles.git
   cd dotfiles
   ```

2. Windows の開発者モードを有効にします。

   シンボリックリンクの作成に必要です。

3. セットアップスクリプトを実行します。

   ```powershell
   .\scripts\install-windows.ps1
   ```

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

Zsh を使用している場合は、以下を実行します。

```zsh
source ~/.zshrc
```

Bash の場合は以下を実行します。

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
- Zsh のプラグインは OS のパッケージマネージャーから別途インストールする必要があります。
- Starship は別途インストールが必要です。
- 設定ファイルの変更は、各ツールの動作に影響する場合があります。

---

Personal dotfiles by [Shicoku](https://github.com/Shicoku).
