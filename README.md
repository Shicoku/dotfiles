# dotfiles

## Features

- Git の共通設定
- PowerShell / Bash の設定
- コマンドのエイリアス・便利関数
- Zed のエディタ設定
- セットアップスクリプトによる設定の自動適用
- 既存設定のバックアップ

## Supported environments

| Environment  | Shell      | Status |
| ------------ | ---------- | ------ |
| Windows      | PowerShell | 対応   |
| WSL          | Bash       | 対応   |
| Raspberry Pi | Bash       | 対応   |

### Managed tools

| Tool       | Configuration |
| ---------- | ------------- |
| Git        | `.gitconfig`  |
| PowerShell | Profile       |
| Bash       | `.bashrc`     |
| Zed        | Settings      |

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

1. リポジトリをクローンします。

   ```bash
   git clone https://github.com/Shicoku/dotfiles.git ~/dotfiles
   cd ~/dotfiles
   ```

2. セットアップスクリプトを実行します。

   ```bash
   bash scripts/install-linux.sh
   ```

3. 設定を再読み込みします。

   ```bash
   source ~/.bashrc
   ```

## Directory structure

```text
dotfiles/
├── shared/
│   ├── git/
│   │   └── .gitconfig
│   └── aliases/
│       └── common.sh
│
├── windows/
│   └── powershell/
│       └── Microsoft.PowerShell_profile.ps1
│
├── linux/
│   └── bash/
│       └── .bashrc
│
├── editors/
│   └── zed/
│       └── settings.json
│
├── scripts/
│   ├── install-windows.ps1
│   └── install-linux.sh
│
├── .gitignore
└── README.md
```

## Updating

設定を変更した場合は、通常の Git 操作で管理します。

```bash
git add .
git commit -m "update: update dotfiles"
git push
```

別の環境に変更を反映する場合は、リポジトリを更新します。

```bash
git pull
```

セットアップスクリプトを再実行することで、設定を再適用できます。

## Backup

セットアップ時に既存の設定ファイルが存在する場合、上書きせずにバックアップを作成します。

Windows:

```text
~/.dotfiles-backup/
```

Linux:

```text
~/.dotfiles-backup/
```

## Notes

- Git のユーザー名やメールアドレスなど、個人環境に依存する設定は各環境で管理します。
- APIキー、トークン、パスワードなどの機密情報はリポジトリに含めません。
- 設定ファイルの変更は、各ツールの動作に影響する場合があります。

---

Personal dotfiles by [Shicoku](https://github.com/Shicoku).
