# iac-lab

## 概要
各プラットフォームが公式に提供する Emulator / Simulator を利用し、クラウドアカウントや実際のクラウドリソースを必要とせずに IaC の学習・検証を行うための実験用リポジトリです。

## 対応プラットフォーム
- AWS
  - [AWS Emulator](https://docs.aws.amazon.com/emulator/latest/userguide/)

## 前提条件
環境構築には [Dev Containers](https://code.visualstudio.com/docs/devcontainers/containers) と [mise](https://mise.jdx.dev/) を使用しています。
必要な CLI ツールは Dev Container の構築時に `mise` 経由で自動でインストールされます。

実アカウントの認証情報や設定との干渉を避けるため、Dev Container の使用を推奨します。

## セットアップ
以下の手順に従うか、`Dev Containers: Clone Repository in Container Volume...` で Dev Container を起動してください。

1. リポジトリを clone し、VS Code で開きます。

   ```bash
   git clone https://github.com/naoki1001/iac-lab.git
   cd iac-lab
   code .
   ```

2. コマンドパレットから `Dev Containers: Reopen in Container` を実行します。

## 利用方法

### AWS Emulator の起動
以下のコマンドで AWS Emulator を起動します。
初回起動時には AWS Emulator が自動でインストールされます。

```bash
mise run aws:start
```

起動中は別のターミナルで作業してください。
終了する際は、起動したターミナルで `Ctrl+C` を押してください。

## 注意事項

### AWS Emulator

- AWS Emulator を停止すると作成したリソースは消失しますが、ローカルの Terraform State は保持されます。演習を再開する際は `terraform plan` で差分を確認してください。
- AWS Emulator は 1 プロセスにつき単一アカウント・単一リージョンに対応しています。
- AWS Emulator と実際の AWS では動作が異なる場合があります。[Releases](https://github.com/aws/aws-emulator/releases) や [Fidelity Tests](https://github.com/aws/aws-emulator-evaluation-suite/releases) を参照し、各サービスの対応状況を確認してください。
