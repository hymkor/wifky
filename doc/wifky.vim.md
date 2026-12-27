## wifky.vim

<!-- source: 779666b697e26796d6 -->
<!-- timestamp: 2010-04-30 07:13:00 -->
vim で wifky のテキストを編集する時に、
シンタックスハイライトさせるための方法をご説明します

### <!-- ((#)) -->. 以下を ~/.vim/syntax/[wifky.vim](wifky.vim.md) として保存してください

<!-- ((ref_text wifky.vim)) -->

### <!-- ((#)) -->. ~/.vimrc に以下の文を追加してください

```
syntax enable
filetype on
au! BufRead,BufNewFile w3mtmp* setfiletype wifky
```

w3mtmp* のところは、ファイル名のパターンです。
w3m 経由で vim を起動させた場合、常に wifky モードと認識するように設定しています。
他のパターンがある場合は w3mtmp* の箇所を変更してください。
<!-- timestamp: 2025-03-19 14:22:43 -->
<!-- comment(0):begin -->
<!-- comment not found -->
<!-- comment:end -->


<!-- ((on_nikky prevday)) --> | <!-- ((on_nikky nextday)) -->