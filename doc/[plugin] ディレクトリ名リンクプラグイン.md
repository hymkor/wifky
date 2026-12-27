## [plugin] ディレクトリ名リンクプラグイン

<!-- source: b507c6577696e6d5025a7c5a3a5ace5afa5a8c5aaecceb5aae5a3f5afa5a7d5a9e5a0b5a4a5a3f -->
<!-- timestamp: 2006-03-09 00:57:00 -->
### (注意)

~~当プラグインは IIS + ActivePerl 環境で機能しないという報告をいただいています。~~
⇒ 0.99.2 にて解消しました。

### ダウンロード
| [index.plg](%5Bplugin%5D%20ディレクトリ名リンクプラグイン.files/index.plg)  |  0.99 以降 
|--|--
| [mvindex.pl](%5Bplugin%5D%20ディレクトリ名リンクプラグイン.files/mvindex.pl)  |  0.83 まで 

### 概要

当プラグインは通常自動判別して得る自スクリプト名(wifky.pl)を、
強制的に「`` ./ ``」(カレントディレクトリ自体)に変更するものです。
これにより、wifky ページ間リンクを

* `` http://～/foo/wifky.pl?p=XXXXX ``

ではなく

* `` http://～/foo/?p=XXXXX ``

とさせることができます。

### 注意

ディレクトリ名を CGI名のエイリアスとするには、これとは別途

* スクリプト名を index.cgi 等にする
* .htaccess 等の DirectoryIndex を設定する(Apache only かな)

などの手をうっておく必要があります。

### 種明し

```
[hayama@YUKIKAZE monjoe.dat]$ cat mvindex.pl

$main::me = './';
[hayama@YUKIKAZE monjoe.dat]$
```

### index.plg と mvindex.pl の違い

mvindex.pl では、ナビゲーションバーなど、一部のリンクについては、
プラグインロードのタイミングの都合、書換えられていませんでした。
index.plg では、グローバル変数設定前に読み込まれるため、
全てのリンクが ディレクトリ宛てに書換えられます。
<!-- timestamp: 2025-03-19 14:22:43 -->
<!-- comment(0):begin -->
<!-- comment not found -->
<!-- comment:end -->


<!-- ((on_nikky prevday)) --> | <!-- ((on_nikky nextday)) -->