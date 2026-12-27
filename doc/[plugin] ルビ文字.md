## [plugin] ルビ文字

<!-- source: b507c6577696e6d5025abe5a3dac8bbbaf -->
<!-- timestamp: 2006-06-03 08:53:00 -->
### 概要

<!-- ((ruby 単語 テキスト)) -->にルビを付ける<!-- ((ruby 機能拡張 プラグイン)) -->です。

```
((ruby 単語 テキスト))にルビを付ける((ruby 機能拡張 プラグイン))です。
```

次のようなタグを利用しています。

```
<ruby><rb>第一引数</rb><rp>(</rp><rt>第二引数</rt><rp>)</rp></ruby>
```

Firefox は本来ルビのタグをサポートしていないのですが、
下記サイトで紹介されている手法を元に CSS で、実現しています。
(ブラウザが Firefox の場合、当プラグインが自動で、CSS を追加するようになっています)

* [
徒書・2001年10月](http://www.akatsukinishisu.net/itazuragaki/2001_10.html#ruby_for_Mozilla_3)
* [
ルビ表示はユーザスタイルシートで!&#x0020;-&#x0020;徒書](http://www.akatsukinishisu.net/itazuragaki/css/use_ruby_style_as_user_stylesheet.html)
* [
&#x0020;&#x0020;404&#x0020;Blog&#x0020;Not&#x0020;Found:css&#x0020;-&#x0020;ルビの理想と現実](http://blog.livedoor.jp/dankogai/archives/50516570.html)

IE , Firefox 以外のブラウザでは、ルビ文字列とならず、

```
単語(テキスト)にルビを付ける機能拡張(プラグイン)です。
```

というような表示になってしまいますので、ご了承ください。
(上記 CSS を使えば、Opera も大丈夫だそうですが、開発者環境で確認できていないので、とりあえず、Firefox だけにしています)

### ダウンロード

[cssruby-20060603.zip](%5Bplugin%5D%20ルビ文字.files/cssruby-20060603.zip)
<!-- timestamp: 2025-03-19 14:22:43 -->
<!-- comment(0):begin -->
<!-- comment not found -->
<!-- comment:end -->


<!-- ((on_nikky prevday)) --> | <!-- ((on_nikky nextday)) -->