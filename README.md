# Mac Utility Apps

macOS メニューバーアプリ（**Stash / Latch / Brew**）の配布サイト（GitHub Pages）。

公開 URL: <https://macstrict.github.io/macos-app-distribution/>

## 収録アプリ

| アプリ | 概要 | 対象 OS | バージョン | ページ |
|---|---|---|---|---|
| Stash | クリップボード履歴（⌘⇧V で検索→貼り付け） | macOS 27+ | 1.1.0 | [stash/](https://macstrict.github.io/macos-app-distribution/stash/) |
| Latch | 外部ディスプレイ管理（配置/ミラー/解像度） | macOS 27+ | 1.2.0 | [latch/](https://macstrict.github.io/macos-app-distribution/latch/) |
| Brew  | スリープ抑止（クラムシェル対応） | macOS 27+ | 1.1.0 | [brew/](https://macstrict.github.io/macos-app-distribution/brew/) |

## 構成

```text
.
├── .github/workflows/pages.yml  # GitHub Pages デプロイ
├── public/
│   ├── index.html               # 統合ランディングページ（ja/en）
│   ├── assets/                  # LP 用アイコン
│   ├── stash/  latch/  brew/    # 各アプリの詳細ページ + assets/
│   └── downloads/               # 配信 DMG
└── scripts/deploy.sh            # DMG / ページ変更のコミット＆プッシュ
```

## デプロイ

`main` ブランチへのプッシュで GitHub Actions が自動的に `public/` を GitHub Pages へデプロイします。
