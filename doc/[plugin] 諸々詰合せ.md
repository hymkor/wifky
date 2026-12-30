## [plugin] 諸々詰合せ

<!-- source: b507c6577696e6d502db4f1a9b5bdc9b7e4abb -->
<!-- timestamp: 2005-09-04 00:00:00 -->
### 概要

サンプルがてらに作った諸々の機能の詰合せセットです。

#### 全バージョン

```
   ((version))
```

<!-- ((version)) -->

プラグインファイルのバージョンリストを表示します。
各プラグインファイルは <code>"～_version"</code>
という名前のバージョン番号を返すコマンドを登録しておく必要があります。

#### more.pl のバージョン

```
((more.pl_version))
```

<!-- ((more.pl_version)) -->

#### 青字

```
    ((blue テキスト))
```

<!-- ((blue テキスト)) -->

テキストを青く表示します。

#### サイズ指定付き画像

```
    ((img 画像ファイル名 幅 高さ))

    ((img nyaosbnr.png 200 66))
```

<!-- ((img nyaosbnr.png 200 66)) --><br clear />

#### バナー(画像付きリンク)プラグイン

```
   ((banner 画像ファイル名 URL))

   ((banner nyaosbnr.png http://www.nyaos.org/))
```

<!-- ((banner nyaosbnr.png http://www.nyaos.org/))((clear))

リンク付きの画像を表示することができます。
((lt)) -->\<｛ファイル名｝ では、添付画像は表示できても、
リンクを張ることが出来ませんでした。

#### recentdays(日付グループ済み更新ページ一覧)プラグイン

内蔵の ((recent)) は、ただ新しい順に列挙するだけですが、
こちらは日付でグループ化します。

```
    ((recentdays [日数]))

    ((recentdays 3))
```


<!-- recentdays(3):begin -->
- 2026/12/26
  - [(2026.12.26)&#x0020;2027年1月中を目途に&#x0020;wifky.nyaos.org&#x0020;を静的HTML化します](%282026.12.26%29%202027年1月中を目途に%20wifky.nyaos.org%20を静的HTML化します.md)
- 2026/11/10
  - [◇文法【２】](◇文法【２】.md)
- 2025/08/06
  - [掲示板&#x0020;Part-VIII](掲示板%20Part-VIII.md)
<!-- recentdays:end -->


### インストール

[more-1.2.zip](%5Bplugin%5D%20諸々詰合せ.files/more-1.2.zip) を解凍し、more.pl を
ワークディレクトリに置くか、プラグインマネージャでアップロードしてください。

[more.pl](%5Bplugin%5D%20諸々詰合せ.files/more.pl) をワークディレクトリ(wifky.dat)に置いてください。

### 変更履歴

* 1.1 (2005/09/04)
* 1.2 (2008/04/30)
    * ソースを最近の書き方に改める。機能に変更はなし。
<!-- timestamp: 2025-03-19 14:22:43 -->
<!-- comment(0):begin -->
<!-- comment not found -->
<!-- comment:end -->


<!-- ((on_nikky prevday)) --> | <!-- ((on_nikky nextday)) -->