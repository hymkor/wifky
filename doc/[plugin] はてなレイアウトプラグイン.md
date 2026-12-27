## [plugin] はてなレイアウトプラグイン

<!-- source: b507c6577696e6d5024afc4a6c4aac5ace5a4a5a2a5a6a5a8c5a7d5a9e5a0b5a4a5a3f -->
<!-- timestamp: 2008-04-12 11:43:00 -->
「はてな」のテーマ(CSS)を利用するためのプラグインです。

* 利用には wifky.pl 1.3.2 以降が必要となります。
* にっきプラグインを利用している場合、
  0.24 以降でないと「最新にっきフル表示画面」
  (a=nikky あるいは 「Print as FrontPage」のチェックが
  入っている場合) が崩れる怖れがあります。

### ダウンロード

[hatenathema-0.1.zip](%5Bplugin%5D%20はてなレイアウトプラグイン.files/hatenathema-0.1.zip)

### はてなテーマ対応方法

はてなのテーマは、tDiary のテーマと同様

* CSS テキストを wifky のページとして登録する
* Tools→General→「Pagename(s) for CSS」にそのページ名を記載する

という手順で設定します。

* 画像などが使われている場合、CSS のページに添付の上、
  CSS 内の URL を記載する箇所に `` <<{添付ファイル名} `` と書いてください。

### tips

まだ全てのテーマが完璧に表示できるというわけではありませんが
若干の CSS の追加などで対応できるかと思います。

* 何かとセンタリングされてしまうのは、
  はてなのテーマは body タグに text-align:center がついているためのようです。
  今のところ、次のように、個別に text-align:left を指定するような CSS
  を追加するなどの調整する必要が要りそうです。

```
/* alignleft.css */
dl,ol,ul{ text-align:left }
```

* 今回はレイアウト変更機能を使っただけなので、
  wifky.pl 側の関数の横取りなどを使えば、もうちょっと改良できるはず…。
  ぼちぼち改善してまいります。
<!-- timestamp: 2025-03-19 14:22:43 -->
<!-- comment(0):begin -->
<!-- comment not found -->
<!-- comment:end -->


<!-- ((on_nikky prevday)) --> | <!-- ((on_nikky nextday)) -->