## [plugin] Notesリンク

<!-- source: b507c6577696e6d502e4f64756375aae5a3f5afa -->
<!-- timestamp: 2011-02-11 00:01:00 -->
Lotus Notes のクライアントをインストールしていると、
「__notes://HOGE051/49256954003B7E29__」
といった URL をブラウザで扱えるようになります。

(ブラウザ自体では直接開けないけれど、リンクを辿ると、
 ノーツクライアントが起動して、DB がオープンされようになります)

当プラグインは、上記のような文字列を URL とみなして、
アンカー化するプラグインです。
`` [～|notes://～] `` や `` notes://～{…} `` といった形式も使えます。

* [notes.pl](%5Bplugin%5D%20Notesリンク.files/notes.pl)

当プラグインの中身は次の通りです。

<!-- ((ref_text notes.pl)) -->

### 変更履歴

* 2010.02.10 初版
<!-- timestamp: 2025-03-19 14:22:43 -->
<!-- comment(0):begin -->
<!-- comment not found -->
<!-- comment:end -->


<!-- ((on_nikky prevday)) --> | <!-- ((on_nikky nextday)) -->