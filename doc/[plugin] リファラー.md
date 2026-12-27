## [plugin] リファラー

<!-- source: b507c6577696e6d5025aae5a5d5a1a5a9e1acb -->
<!-- timestamp: 2005-10-08 00:00:00 -->
ブラウザの参照元(referer)を記録・表示するプラグインです。

```
((referer 排除キーワード…))
```

[referer.pl](%5Bplugin%5D%20リファラー.files/referer.pl)

添付ファイル referer.txt に、参照元 URL を記録し、
それをプラグインの位置に表示します。

ほっとくと、自サイトの URL がどんどこ登録されてしまうので、
通常は

```
((referer hayamatta zetamatta nyaos.org))
```

などと URL に含まれてそうなキーワードを
記述しておくとよいでしょう。

しかし、リファラー SPAM を排除するには、
ちーと機能不足なんで、もっと高機能なのが
必要ですね。。

* 0.01 (788 bytes, at 2005/10/08 15:25:48)
    * 初版
* 0.02 (830 bytes, at 2005/10/08 20:56:14)
    * ページ名を正常に取得できないというバグを修正
    * 表示のエスケープ漏れ対応
    * class="referer" を指定するようにした。
<!-- timestamp: 2025-03-19 14:22:43 -->
<!-- comment(0):begin -->
<!-- comment not found -->
<!-- comment:end -->


<!-- ((on_nikky prevday)) --> | <!-- ((on_nikky nextday)) -->