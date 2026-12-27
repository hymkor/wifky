## [Q] can not access (ワークディレクトリ名) と表示される

<!-- source: b515d5023616e602e6f6470216363656373702825afe1acb5afa5a7c5a3a5ace5afa5a8c5aaecceb92024a8c9cdbcb8a4a5b4ace4abe -->
<!-- timestamp: 2009-01-19 01:57:00 -->
Sourceforge.jp のように、suexec されていない CGI 実行環境の場合、パーミッション上、CGI が自分でサーバ上に ワークディレクトリを作成できない場合があります。
(一般のホスティングサービスでは少数派のようです)

この場合、ユーザがワークディレクトリを事前に作成しておく必要があります。
置いたスクリプト名に対応して、
* スクリプト名が「wifky.cgi」「wifky.pl」の時
  * (～1.4) ``mkdir wifky.dat`` 
  * (1.5～) ``mkdir wifky.d`` 
* スクリプト名「index.cgi」の時
  * (～1.4) ``mkdir index.dat``
  * (1.5～) ``mkdir index.d``

などとワークディレクトリを自分で作成してください。(括弧内はバージョンナンバー)

この後、ワークディレクトリのパーミッションは、
ウェブサーバユーザが書き込めるようにしてください。
* スクリプト名が「wifky.cgi」「wifky.pl」の時
  * (～1.4) ``chmod go+w wifky.dat/``
  * (1.5～) ``chmod go+w wifky.d/``
* スクリプト名「index.cgi」の時
  * (～1.4) ``chmod go+w index.dat/``
  * (1.5～) ``chmod go+w index.d/``

(go+w とするは、極めて危険ではあるのですが…)

逆に、``chmod a+rwx .`` などとワークディレクトリの親を CGI から書き込み可能状態にして、wifky がワークディレクトリを自動作成できるようにしてしまうと、**ワークディレクトリが CGI 実行ユーザの所有物になり、プラグインなどを置けなくなってしまう**怖れがあります。ご注意ください。
<!-- timestamp: 2025-03-19 14:22:43 -->
<!-- comment(0):begin -->
<!-- comment not found -->
<!-- comment:end -->


<!-- ((on_nikky prevday)) --> | <!-- ((on_nikky nextday)) -->