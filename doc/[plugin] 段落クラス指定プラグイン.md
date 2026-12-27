## [plugin] 段落クラス指定プラグイン

<!-- source: b507c6577696e6d5023cacdcee5afa5a9e5a9bbb8d4cae5a7d5a9e5a0b5a4a5a3f -->
<!-- timestamp: 2006-07-29 06:45:00 -->
段落のクラス(スタイル)を個別に指定するプラグインです。

[anyclass-20060722.zip](%5Bplugin%5D%20段落クラス指定プラグイン.files/anyclass-20060722.zip)
| wifky 1.0  |  × 
|--|--
| wifky 1.1  |  ○ 

段落の先頭に「.」(ピリオド)＋クラス名＋改行を置くと、
その段落を \<div class="クラス名"\>～\</div\> で囲みます。

### 例

```
.blue
あはは
```

```
<div class="blue">
<p>あはは</p>
</div>
```

### 変更履歴
* 2006.07.22
  * 1.1.1_1 よりの新ブロック文法プラグインAPI へ対応しなおした。
<!-- timestamp: 2025-03-19 14:22:43 -->
<!-- comment(0):begin -->
<!-- comment not found -->
<!-- comment:end -->


<!-- ((on_nikky prevday)) --> | <!-- ((on_nikky nextday)) -->