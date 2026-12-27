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

<!-- timestamp: 2025-03-19 14:22:43 -->
<!-- comment(0):begin -->
<!-- comment not found -->
<!-- comment:end -->


<!-- ((on_nikky prevday)) --> | <!-- ((on_nikky nextday)) -->
## (2026.12.26) 2027年1月中を目途に wifky.nyaos.org を静的HTML化します

<!-- source: 8223032363e21323e223639202230323737cfa137bee3c6e4a2fcccd5c3d4abc02779666b697e2e69716f637e2f62776024a2f0c5c5caa8445d4c42bdb4a7b4aed4a9b -->
<!-- timestamp: 2026-12-26 14:30:46 -->
昨今のインターネットの治安状況の悪化を鑑み、当サイト wifky.nyaos.org を静的 HTML 化します。

コメント欄はかなり前から閉じて読み取り専用状態となっており、問い合わせは GitHub のみであるため、特に wifky のサポート体制は特に変わらないという認識です。

予定としては、サーバーレンタルの契約が2027年2月いっぱいのため、1月中を考えています。

----

wifky コンテンツの HTML 化には、専用の[移行ツール](https://github.com/hymkor/go-wifky)を開発しています。
自分用ツールゆえに、すべてオートマチックではなく、文法やプラグインすべてをサポートしているわけではないのですが、使いたい人がいるようであればサポートは可能です。
（HTML化の中間生成物として markdown ファイルも生成するため、そちらを他のサービスへインポートさせることも可能だと思います）

現状は９割できており、変換結果は https://hymkor.github.io/wifky のようになっています。
（移行は wifky.nyaos.org の参照先をこの GitHub Pages へ切り替える形となる）

---

最近、本サイトのいろんなページの更新日時が最近になっています。実はページ移行テスト時、移行とは関係なく添付ファイルがロストしているページが多々見つかり、それらを古いバックアップから復元しているためです。
移行のタイミングで、タイムスタンプも復元しますので、更新日時も戻る予定です。

以上、よろしくお願いいたします。
<!-- timestamp: 2025-03-19 14:22:43 -->
<!-- comment(0):begin -->
<!-- comment not found -->
<!-- comment:end -->


<!-- ((on_nikky prevday)) --> | <!-- ((on_nikky nextday)) -->
## (2025.04.08) wifky 1.6.0_1 を公開しました

<!-- source: 8223032353e20343e203839202779666b6970213e263e203f513024a2f8b8f3bba4a7b4aed4a7b4afb -->
<!-- timestamp: 2025-04-08 12:53:24 -->
[issue&#x0020;#3：長文を書くと、previewも長くなり本文入力Windowまでの距離が遠くなり、記述が困難になる](https://github.com/hymkor/wifky/issues/3) での修正を反映しました。

くわしくは https://github.com/hymkor/wifky/releases/tag/1.6.0_1 をご覧ください。
<!-- timestamp: 2025-03-19 14:22:43 -->
<!-- comment(0):begin -->
<!-- comment not found -->
<!-- comment:end -->


<!-- ((on_nikky prevday)) --> | <!-- ((on_nikky nextday)) -->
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
<!-- timestamp: 2025-03-19 14:22:43 -->
<!-- comment(0):begin -->
<!-- comment not found -->
<!-- comment:end -->


<!-- ((on_nikky prevday)) --> | <!-- ((on_nikky nextday)) -->
## (2025.03.19) wifky 1.5.13_4 を公開しました

<!-- source: 8223032353e20333e213939202779666b6970213e253e21333f543024a2f8b8f3bba4a7b4aed4a7b4afb -->
<!-- timestamp: 2025-03-19 15:58:51 -->
### 変更点

* 文字コード指定で、`` <meta http-equiv="Content-Type" content="text/html; charset=.."> `` のかわりに HTML 5 で推奨されている `` <meta charset=".."> `` を使用するようにしました。
* DOCTYPE指定の `` <!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"> `` が Firefox で warning となっていたため、HTML 5 で推奨されている `` <!DOCTYPE html> `` を使用するようにしました。
* Perl 5.26 以降で、正規表現中の 未エスケープの左波括弧 `` { `` が非推奨 (deprecated) となり、`` Unescaped left brace in regex is passed through in regex `` という警告が出るようになった問題に対応しました。

### ダウンロード

* https://github.com/hymkor/wifky/releases/tag/1.5.13_4
<!-- timestamp: 2025-03-19 14:22:43 -->
<!-- comment(0):begin -->
<!-- comment not found -->
<!-- comment:end -->


<!-- ((on_nikky prevday)) --> | <!-- ((on_nikky nextday)) -->
