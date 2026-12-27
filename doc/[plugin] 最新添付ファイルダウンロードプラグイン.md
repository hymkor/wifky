## [plugin] 最新添付ファイルダウンロードプラグイン

<!-- source: b507c6577696e6d502ab7cfb7b5cab9c5d5a5d5a1a5a4a5abe5a0c5a6a5a3f5ade1acb5a9c5a7d5a9e5a0b5a4a5a3f -->
<!-- timestamp: 2012-02-13 13:38:00 -->
ワイルドカードで指定された添付ファイル群の中で、
辞書順で最も最後になるファイルへのリンクを作成します。

wifky の添付ファイル機能でソフトウェアパッケージを配布する際、
バージョンアップする度にリンク(`` <<{…} ``)を書換える手間を省くために作成しました。

#### ダウンロード

* <!-- ((latest_attach latest_attach-*.zip)) -->

#### 使い方

hogehoge-0.1.zip , hogehoge-0.2.zip … hogehoge-0.9.zip とある時に

```
((latest_attach hogehoge-*.zip))
```

とすると、hogehoge-0.9.zip へのリンクが作成されます。

#### 注意

あくまで名前の辞書順であるため、hogehoge-0.9.zip と hogehoge-0.10.zip がある場合、
hogehoge-0.9.zip の方のリンクになってしまいますので、御注意ください。

#### 変更履歴

* 0.1 (2012.02.13)
    * 初版
<!-- timestamp: 2025-03-19 14:22:43 -->
<!-- comment(0):begin -->
<!-- comment not found -->
<!-- comment:end -->


<!-- ((on_nikky prevday)) --> | <!-- ((on_nikky nextday)) -->