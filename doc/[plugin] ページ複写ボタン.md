## [plugin] ページ複写ボタン

<!-- source: b507c6577696e6d5025aad1acb5a8bac3acbcc5acd5afb5a3f -->
<!-- timestamp: 2006-06-25 21:16:00 -->
現在表示されているページをテンプレートとして、
これを複写するフォームを表示します。

[duppage-20060625.zip](%5Bplugin%5D%20ページ複写ボタン.files/duppage-20060625.zip)




ページ内に

```
((duppage))
```

と記述すると、こんな感じに表示されます(以下は画像です)。

![duppage-image.jpg](%5Bplugin%5D%20ページ複写ボタン.files/duppage-image.jpg)
<br clear />

* 複写先には ((duppage)) というプラグイン呼び出し語句は転記されません。
* デフォルトでは、[Edit] 相当の編集画面になりますが、
  `` ((duppage -a)) `` あるいは `` ((duppage --authorize:limited)) `` と
  指定すると、[Edit(Admin)] 相当の編集画面になり、パスワード入力欄が現れます。
    * 実のところ、-a を付けて、パスワード入力欄を表示させても、
   HTMLソースをローカルに落して、\<input\>タグを変更したフォームから入力されると、
   簡単に突破されてしまいます。
    * 本当に、非管理者以外の新規ページ登録を完全に封じるには、
   [Tools] の □ forbid any one but administrator creating a new page.
   にチェックを入れるしかありません。

### 変更履歴

* 2006/06/17
    * 初版
* 2006/06/18 
    * -a 追加
* 2006/06/22
    * 虫繕：サニタイズ漏れ
* 2006/06/25
    * 虫繕：hidden 内の本文のWiki文法に対して加工処理が働いてしまう問題に対応(フォーム文字列を凍結させることで対応)
<!-- timestamp: 2025-03-19 14:22:43 -->
<!-- comment(0):begin -->
<!-- comment not found -->
<!-- comment:end -->


<!-- ((on_nikky prevday)) --> | <!-- ((on_nikky nextday)) -->