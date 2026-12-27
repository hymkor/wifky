## [plugin] インクルード

<!-- source: b507c6577696e6d5025a4a5a3f5afa5abe1acb5a9c -->
<!-- timestamp: 2011-07-18 21:45:00 -->
### 概要

他のページの内容をそのまま取り込みます。

```
((include ページ名))
```

* 無限 includeを避けるため、被 include されたページから、さらに include することは出来ません。
* 引数に二つ以上の空白や、先頭・末尾に空白を含む場合は二重引用符でページ名を囲む必要があります。

### インストール

[include-1.3.zip](%5Bplugin%5D%20インクルード.files/include-1.3.zip) を展開後、ファイル「``include.pl``」を
サーバのワークディレクトリ(``wifky.d`` *or* ``wifky.dat``)内に置いてください。

### 例

「<tt>((include [plugin] インクルード))</tt>」は下記の通りになります。
( \<blockquote\>で囲んでいるので、斜体になっていますが )

> <!-- ((include "[plugin] インクルード")) -->

↑ プラグインがエラー表示している箇所がありますが、
これは include されたページの中から、さらに include している為です。

### 変更履歴

* 2011.07.18 [include-1.3.zip](%5Bplugin%5D%20インクルード.files/include-1.3.zip)
    * ページ名の見出しを表示しないようにした(余計なことをしないようにした)
    * ページが存在しない時のエラーメッセージがおかしいのを修正
* 2008.12.28 [include-1.2.zip](%5Bplugin%5D%20インクルード.files/include-1.2.zip)
    * ページ名の見出しのタグを変更できるようにした。
    * 多重 include している場合、エラーメッセージを出していたのを、
   単にリンクだけを表示するようにした。
* 2005.09.27 1.1
    * 0.75 における print_page 関数の仕様変更に対応。
* 2005.09.03 1.0
    * 初版リリース
<!-- timestamp: 2025-03-19 14:22:43 -->
<!-- comment(0):begin -->
<!-- comment not found -->
<!-- comment:end -->


<!-- ((on_nikky prevday)) --> | <!-- ((on_nikky nextday)) -->