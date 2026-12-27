## [plugin] ロボットステルスプラグイン

<!-- source: b507c6577696e6d5025ade5acd5a3c5a8c5a9b5a6c5abe5a9b5a7d5a9e5a0b5a4a5a3f -->
<!-- timestamp: 2008-04-29 23:38:00 -->
行儀の悪いロボットがクロールしてきた時、
本文を見せず、エラー画面を表示させるプラグインです。

[ウェブ魚拓](http://megalodon.jp/)を回避するのにも使えます
(「Megalodon」を登録すればよい)

利用には wifky **1.1.3 以降**が必要です。

### 利用方法

プラグインファイル [robot_stealth.pl](%5Bplugin%5D%20ロボットステルスプラグイン.files/robot_stealth.pl) をワークディレクトリに置いたら、
設定画面の Robot Stealth の項目に、
ロボットのエージェント名に含まれる文字列のリストを、
改行で区切って、登録してください。

ユーザエージェント名については、
http://www.openspc2.org/userAgent/
が参考になるかと思います。

### 注意

うっかりと「Mozilla」なんて文字列を指定しまうと、
ブラウザで操作不能に陥ってしまいます。

その際は、あわてず、URL に \&a=tools の引数を付けて、
設定画面を開いて、登録を解除してください。
(Mozilla という単語を含むエージェントに限り、
 a=tools,a=preferences のアクセスを許します)
<!-- timestamp: 2025-03-19 14:22:43 -->
<!-- comment(0):begin -->
<!-- comment not found -->
<!-- comment:end -->


<!-- ((on_nikky prevday)) --> | <!-- ((on_nikky nextday)) -->