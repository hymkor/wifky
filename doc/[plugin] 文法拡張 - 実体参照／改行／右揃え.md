## [plugin] 文法拡張 - 実体参照／改行／右揃え

<!-- source: b507c6577696e6d502ac8bbc1a3b8c4c5a02d202cb2c2cecbb2beb8cf22bef9b4df21b6a2c7b4a8a -->
<!-- timestamp: 2007-06-03 19:59:00 -->
### 概要

これまで `` ((～)) `` コマンドベースで実装されていた一部機能を、
簡略化した文法で利用できるようにします。

* (インライン文法) **``\&xxxx;``**
    * そのまま実体参照と解釈
    * 従来の `` ((v xxxxx)) `` と等価
* (インライン文法) **行末の ``~`` (チルダ)**
    * 物理改行へ変換
    * 従来の ```<br />``` と等価
* (ブロック文法) **``\>\>本文\>\>``**
    * 右寄せ
    * 従来はなかったが、CSS の定義で実現できなくもなかった。

### 対応状況
| wifky 1.0 (安定版)  |  × 
|--|--
| wifky 1.1 (開発版)  |  ○ 

### ダウンロード

* [syntax_ex-0.1.zip](%5Bplugin%5D%20文法拡張%20-%20実体参照／改行／右揃え.files/syntax_ex-0.1.zip)

### 設定

**デフォルトでは各変換は off になっています**。
設定画面でチェックを入れて、有効にしてください。

8\<
Syntax extender 0.1

□ Enable to replace ~+Linefeed to <br>
□ Enable to use Entity References (\&#...;)
□ Enbale to replace \>\>...\>\> to \<div align="right"\>...\</div\>
\>8
<!-- timestamp: 2025-03-19 14:22:43 -->
<!-- comment(0):begin -->
<!-- comment not found -->
<!-- comment:end -->


<!-- ((on_nikky prevday)) --> | <!-- ((on_nikky nextday)) -->