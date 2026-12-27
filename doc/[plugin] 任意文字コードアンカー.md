## [plugin] 任意文字コードアンカー

<!-- source: b507c6577696e6d5027c4a0b5dac8bbbaf5a3b1acb5a9c5a2a5a3f5aba1acb -->
<!-- timestamp: 2008-06-21 15:34:00 -->
```
((a http://ja.wikipedia.org/wiki/源義経 "Wikipediaの源義経のページ"))
```

のように URL の中に直接日本語を書くことができるプラグインです。

[a.pl](%5Bplugin%5D%20任意文字コードアンカー.files/a.pl)

* デフォルトでは、日本語部を UTF-8 変換してから、%nn形式に変換します。
* ShiftJIS変換する時は「-s」
  EUC-JP変換する時は「-e」を URL の前に書いてください。
* 日本語ドメインは残念ながら未対応です(punycodeという別のコードであるためです)
* 第二引数の被リンク文字列は省略可能です。
<!-- timestamp: 2025-03-19 14:22:43 -->
<!-- comment(0):begin -->
<!-- comment not found -->
<!-- comment:end -->


<!-- ((on_nikky prevday)) --> | <!-- ((on_nikky nextday)) -->