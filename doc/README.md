## FrontPage

<!-- source: 6427f6e64705167656 -->
<!-- timestamp: 2023-02-23 14:46:16 -->
![wifky_s.jpg](FrontPage.files/wifky_s.jpg)

wifky はインストールのしやすさを重視した、
軽量指向の WikiEngine です。

### 特徴

* 1ファイルを FTP で置き、実行属性を付けるだけで導入完了
* Perl 5.004 以上であればよく、外部ライブラリは不要、どこでも動作可能
* 画像・添付ファイル・1行コメントなど必要十分な機能を装備
* プラグイン追加以外、設定変更・テーマ編集が全てブラウザ操作のみで可能
* FTPで置くだけで、本体ファイル修正不要のプラグイン追加
    * 「プラグインマネージャー」というプラグインを導入することで、
    プラグイン追加もブラウザで行うことも可能
* ページ凍結・新規ページ作成の禁止など、
  個人テキストサイト構築ツールとしての機能が充実[^mhee0]
* スクリプトは修正BSDライセンスで公開され、自由に修正・再配布・こっそり利用が可能

インストールは[こちら](インストールについて.md)です。

<!-- ((lastdiary 4)) -->

[^mhee0]: それ、wiki?

## (2025.04.08) wifky 1.6.0_1 を公開しました

<!-- source: 8223032353e20343e203839202779666b6970213e263e203f513024a2f8b8f3bba4a7b4aed4a7b4afb -->
<!-- timestamp: 2025-04-08 12:53:24 -->
[issue&#x0020;#3：長文を書くと、previewも長くなり本文入力Windowまでの距離が遠くなり、記述が困難になる](https://github.com/hymkor/wifky/issues/3) での修正を反映しました。

くわしくは https://github.com/hymkor/wifky/releases/tag/1.6.0_1 をご覧ください。
## (2025.03.19) wifky.nyaos.org を Fancy-URL 化し、https 対応しました

<!-- source: 8223032353e20333e213939202779666b697e2e69716f637e2f62776024a2f026416e63697d25525c4022bdb4a7b1a2a8647470737022c0d1bef4a7b4aed4a7b4afb -->
<!-- timestamp: 2025-03-19 22:11:02 -->
当サイトに対して、PCからブラウザでアクセスする分には問題ないのですが

* スマートフォンからアクセスすると、URL のうち EUC-JP を含むファイル名パラメータが壊れてしまう
* スマートフォンの GitHub アプリからアクセスすると、信頼できないサイトである警告がいちいち出てしまう

という問題が発生するため、以下の対応を行いました。

* [Fancy-URL](%5Bplugin%5D%20静的HTML風URL.md) 化
    * `` index.cgi?p=(EUC-JPページ名)&f=(EUC-JP添付ファイル名) `` <br />
   　↓<br />
   `` index.cgi/(16進数文字列化されたページ名)/(16進数文字列化された添付ファイル名) ``
* https 化
    * SAKURA Internet経由で、Let's Encrypt の SSL サーバ証明書を発行してもらいました。

既存のリンクからの URL パラメータも利用可能なので、この対応に伴うリンク切れはありません。
wifky サイト内の内部リンクは次のとおりです。

* パス部分は自動的に Fancy-URL 化されます。
* プロトコル部分(http/https)は最初にアクセスしたページのプロトコルがそのまま他のリンクにも引き継がれるので、外部からの被リンク次第となります。<br />
  （GitHubからのリンクは手動で一つ一つ直しています）

スクリプト自体は UTF8 に対応しているので、本当はコンテンツも全部 UTF-8 化するのがよいのですが、ちょっと量が多く大事になるので、今回も見送りました<br />
（リンクも切れるし）
## (2025.03.19) wifky 1.5.13_4 を公開しました

<!-- source: 8223032353e20333e213939202779666b6970213e253e21333f543024a2f8b8f3bba4a7b4aed4a7b4afb -->
<!-- timestamp: 2025-03-19 15:58:51 -->
### 変更点

* 文字コード指定で、`` <meta http-equiv="Content-Type" content="text/html; charset=.."> `` のかわりに HTML 5 で推奨されている `` <meta charset=".."> `` を使用するようにしました。
* DOCTYPE指定の `` <!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"> `` が Firefox で warning となっていたため、HTML 5 で推奨されている `` <!DOCTYPE html> `` を使用するようにしました。
* Perl 5.26 以降で、正規表現中の 未エスケープの左波括弧 `` { `` が非推奨 (deprecated) となり、`` Unescaped left brace in regex is passed through in regex `` という警告が出るようになった問題に対応しました。

### ダウンロード

* https://github.com/hymkor/wifky/releases/tag/1.5.13_4
## (2025.03.19) sourceforge／OSDN → GitHub への移行に着手しました

<!-- source: 8223032353e20333e21393920237f65727365666f6277656f2f43544e4022aaa02749647845726024a8d4aec0bcd9b4d4abc3c5ecbae4a7b4aed4a7b4afb -->
<!-- timestamp: 2025-03-19 20:14:17 -->
* [「スラド」と「OSDN」は結局終了へ&#x0020;～サービス終了予定は3月31日&#x0020;-&#x0020;やじうまの杜&#x0020;-&#x0020;窓の杜&#x0020;](https://forest.watch.impress.co.jp/docs/serial/yajiuma/1670651.html)

今までファイル置き場として、OSDN (旧sourceforge.jp）のストレージを利用してきましたが、上記のとおりサービス終了がアナウンスされており、また現在すでにダウンロードページもほとんど機能していないようなので、主要なファイルから [GitHub&#x0020;の&#x0020;Releases&#x0020;ページ](https://github.com/hymkor/wifky/releases) へ移動させ始めました。

本サイトからのリンクも新しいものから順次張り替えを行っていきます（古いものはしないかもしれません）

また、GitHub Releases OR [GitHub&#x0020;の&#x0020;Discussion](https://wifky.nyaos.org%20へ移行できていない%20sourceforge%20/%20OSDN%20コンテンツで、ダウンロードできず不都合なものがありましたら、https://github.com/hymkor/wifky/discussions/2) へ一報ください。

wifky の発展においては、旧 sourceforge.jp / OSDN にはたいへんお世話になりました。
運営に携わってこられた各位に、この場を借りてお礼を申し上げます。ありがとうございました。
