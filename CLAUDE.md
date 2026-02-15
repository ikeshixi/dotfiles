# Python環境設定

このプロジェクトはuvで環境管理しています。

## セットアップ
- Python環境: uv
- 仮想環境: `.venv/`
- パッケージ管理: `uv pip`

## 新しいパッケージをインストールする場合
```bash
source .venv/bin/activate
uv pip install <package-name>
```

## コマンド実行前に必ず
```bash
source .venv/bin/activate
```
を実行してください。

# Git ルール

## コミット時のステージング
- `git add` する際は `.gitignore` 以外の変更ファイルをすべてステージングする（`git add -A`）
- 特定のファイルを除外する指示がない限り、変更・新規ファイルをすべて含める

## .gitignore の管理
- `.gitignore` にはraw dataおよび中間生成物（解析パイプラインで再生成可能なデータ）を登録する
- 新しい解析パイプラインを作成し中間生成物が生じる場合、コミット前にそのデータディレクトリを `.gitignore` に追加する
- コミット前に `git status` で中間生成物がステージングされていないことを確認する