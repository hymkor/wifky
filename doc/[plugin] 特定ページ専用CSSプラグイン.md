## [plugin] 特定ページ専用CSSプラグイン

<!-- source: b507c6577696e6d5026c3c4cae5aad1acb5a8b0ccedc1d3435355a7d5a9e5a0b5a4a5a3f -->
<!-- timestamp: 2006-10-21 20:11:00 -->
特定のページのみに適用される CSS を定義できるようにするプラグインです。
wifky 1.1向けです。

* [pagecustomcss-0.1.zip](%5Bplugin%5D%20特定ページ専用CSSプラグイン.files/pagecustomcss-0.1.zip)

このプラグインを導入すると、Tools 画面に以下の項目が追加されます。
* Prefix for Page-custom CSS
  * 専用CSSページのページ名の接頭語を定義します。
* Postfix for Page-custom CSS 
  * 専用CSSページのページ名の接尾語を定義します。

たとえば、「Prefix for Page-custom CSS」に「``CSS for ``」と記述すると、
「CSS for FrontPage」というページが、
「FrontPage」に対する追加CSSを定義するページとなります。

* Prefix…,Postfix… 双方が未定義の場合、機能は off になります。
* 静的URLプラグインとの併用時に、うまく動作しなかったという報告があります(調査中)
<!-- timestamp: 2025-03-19 14:22:43 -->
<!-- comment(0):begin -->
<!-- comment not found -->
<!-- comment:end -->


<!-- ((on_nikky prevday)) --> | <!-- ((on_nikky nextday)) -->