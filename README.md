# はじめてのゲームプログラミング

プログラミング経験ゼロから、2D・3Dシューティングゲームを作る日本語教材です。個人の学習・制作プロジェクトとして公開するための構成です。

JavaScriptとProcessing（Javaモード）のどちらかを選んで、第0章から始めてください。二つを同時に覚える必要はありません。

## 学習を始める

1. GitHub Pagesが有効な場合は、リポジトリの About や Settings → Pages に表示されるサイトURLから教材を開きます。
2. ファイルを手元で使う場合は **Code → Download ZIP**、または公開済みの Releases から取得します。
3. ZIPをすべて展開し、`index.html` をブラウザで開いてください。

- [教材の目次](index.html)（GitHub Pages上または展開後のブラウザで閲覧）
- [JavaScript：第0章](javascript/00.html)
- [Processing：第0章](processing/00.html)
- [発展編：VECTOR STRIKE](advanced.html)

## 学べる内容

| 範囲 | 内容 |
| --- | --- |
| 第0〜5章 | 環境準備、文字出力、変数、条件分岐、繰り返し、関数 |
| 第6〜10章 | 座標、2D描画、アニメーション、入力、配列、2Dシューティング |
| 第11〜17章 | 3D描画、座標と回転、移動、射撃、敵、当たり判定、ゲーム完成 |
| 発展編 | VECTOR STRIKEの完成版と読み解き方 |

各コース18章（第0〜17章）、独立した実行サンプル17本ずつ、全文コード、図解、練習問題・解答を収録しています。

## 動作環境

- JavaScript第0〜10章：Windowsを想定。Chrome / Edgeなどのブラウザとテキストエディター。
- JavaScript第11〜17章・発展編：Three.js 0.180.0、WebGL 2対応ブラウザ、インターネット接続（CDN）。
- Processing：Processing 4のJavaモード。P3Dを使う章では対応するグラフィック環境が必要です。Processing本体は[公式サイト](https://processing.org/download)から入手してください。
- 教材本体の表示にNode.jsやビルドは不要です。

## フォルダ構成

```text
first-game-programming/
├── index.html          # 教材トップ
├── style.css           # 教材共通スタイル
├── javascript/        # 解説HTMLと実行サンプル
├── processing/        # 解説HTMLとPDEスケッチ
├── advanced.html       # 発展編の解説
├── advanced/           # 完成版ゲームと補助サンプル
├── README.md
├── CHANGELOG.md
├── THIRD_PARTY_NOTICES.md
└── .nojekyll           # GitHub Pagesで静的HTMLを配信
```

Processingのスケッチは `Lesson01/Lesson01.pde` のように、フォルダとファイルの名前をそろえてください。

## 動作確認状況

- 既存教材のJavaScript第1〜10章はChromiumで表示・入力・移動・命中・得点加算を確認済み。
- Processingの第1〜17章は従来の代替APIによるJava型・構文チェック済み。Processing実機での全章確認は未完了です。
- Three.jsを使う章の実際のWebGL描画は未確認です。
- 今回の整理では教材のリンクと掲載コードの整合性、HTML内のJavaScript構文を再点検しています。

## 不具合・誤記の報告

Issuesが有効な場合は、該当コース・章・実行環境・再現手順・エラーメッセージを添えて報告してください。個人情報や認証情報は書き込まないでください。

## 利用条件

教材・サンプルコードのライセンスは公開前に決定する予定です。現時点でMITやCC BYによる再配布・改変の許諾を宣言していません。第三者ソフトウェアはそれぞれのライセンスに従います（[第三者ライブラリについて](THIRD_PARTY_NOTICES.md)）。
