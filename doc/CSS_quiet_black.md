## CSS_quiet_black

<!-- source: 343535f51757965647f526c61636b6 -->
<!-- timestamp: 2006-02-03 01:31:00 -->
.main {
    width: 80%; margin: 0px 0px 0px 20%;
}

.sidebar {
    width: 18%; position: absolute; top: 0px; left: 0px;
}

table{
    border-collapse:collapse;
    border-width:2px ;
    border-style:solid ;
    border-color:white;
    margin-left:4em;
}

td,th{
    border-width:1px ;
    border-style:solid ;
    border-color:white;
    padding:3px;
}

/*
shared style sheet for tDiary.

Copyright (C) 2001-2005, TADA Tadashi \<sho@spc.gr.jp\>
You can redistribute it and/or modify it under GPL2.
* /

/*
nyear
* /
h2 span.nyear {
	font-size: small;
}

/* 
calendar2 plugin
* /
table.calendar {
	font-size: 90%;
	line-height: 1.1em;
}
table.calendar td {
	margin: 0px;
	text-align: right;
	padding: 0px;
}
table.calendar td.calendar-prev-month, table.calendar td.calendar-current-month, table.calendar td.calendar-next-month {
	text-align: center;
}

/*
footnote plugin
* /
div.body span.footnote {
	vertical-align: super;
	font-size: 70%;
}
div.footnote {
	font-size: small;
}
p.footnote {
	margin: 0.5em;
	padding: 0em;
}

/*
quoted source
* /
p.source{
	margin-right: 1.5em;
	text-align: right;
	font-size:90%;
	font-style: italic;
}

/*
amazon plugin
* /
img.left {
	float: left;
	margin: 0.5em;
}

img.right {
	float: right;
	margin: 0.5em;
}

div.section, div.comment {
	clear: both;
}

/*
image plugin
* /
img.photo {
	float: right;
	margin: 0.5em;
}

/*
calendar3 plugin
* /
.calendar-popup {
	display: none;
	text-align: left;
	position: absolute;
	padding: 0 1ex 0 1ex;
	background-color: #fff;
	color: #000;
	border-style: solid;
	border-width: 1px;
}

.calendar-sunday {
	color: #f00;
}

.calendar-saturday {
	color: #00f;
}

.calendar-weekday {
	color: #000;
}

.calendar-normal {
}

.calendar-day {
}

.calendar-todo {
	border-style: solid;
	border-color: #f00;
	border-width: 1px;
}

/*
highlight plugin
* /
.highlight {
	color: #000;
	background: #ffff66;
}

/*
calendar2 plugin
* /
td.calendar-day img {
	width: 25px;
	height: 25px;
	border: 0;
}

/*
sidebar lists
* /
/* disable for wifky
div.sidebar h3 {
	font-size: medium;
	margin-top: 0.5em;
	margin-bottom: 0.1em;
}

div.sidebar ul {
	margin-top: 0.1em;
	margin-bottom: 0.5em;
	margin-left: 1.5em;
	padding-left: 0em;
}
div.sidebar ol {
	margin-top: 0.1em;
	margin-bottom: 0.5em;
	margin-left: 2em;
	padding-left: 0em;
}
div.sidebar ul ul, div.sidebar ol ul {
	margin-left: 1em;
}

ul.recent-list-item {
	list-style-type: none;
}
* /

/*
category_to_tag plugin
* /
div.day div.tags {
	font-size: 80%;
	text-align: right;
}

/*
recent_list plugin (obsolute)
* /
p.recentitem {
	font-size: 90%;
	margin-top: 0px;
	margin-bottom: 0px;
}

div.recentsubtitles {
	font-size: 90%;
	margin-top: 0px;
	margin-bottom: 1em;
	margin-left: 1em;
}

/*
Title: Quiet_black
Revision: $Revision: 1.10 $
Author: s.sawada
Access: moonwave@ba2.so-net.ne.jp
License: GPL
Comment: 黒バック独特の嫌味を消すように配慮したテーマ
* /

/*
	quiet_black.css: Style Sheet of tDiary $Revision: 1.10 $
	Copyright (C) 2002 by s.sawada \<http://mwave.sppd.ne.jp/diary/>
* /

/*
このthemeは、段落の先頭が1文字分インデントされる仕様です
* /

/*
ページ全体の基本的な設定。背景色や文字色など
* /
body {
	background-color: #333333;
	color: #dddddd;
	margin: 1em;
}

A:link{color: #ffffff;}
A:link:hover{color:red;}
A:visited{color: #ffff66;}

a { text-decoration:none; }

/*
ページトップにある操作ボタンの並ぶ行の設定
* /
div.adminmenu {
	padding : 3px;
	text-align: right;
	margin-bottom: 0;
}

/*
ページトップにある操作ボタン自体の設定
* /
span.adminmenu {
}

/*
日記タイトルの設定
* /
h1 {
	text-align: center;
	border-width: 0 0 2px 0;
	border-color:#ffffff;
	border-style: solid;
	padding-bottom: 1em;
	margin: 40px 10px 50px 10px;
}

/*
カレンダーの設定
* /
div.calendar {
	padding : 3px;
	text-align: left;
	font-size: 80%;
	margin: 3em 10px 0 10px;
	text-indent: 0;
}

/*
ヘッドラインの設定
* /
.headline {
	border-width : 0 0 1px 0;
	border-style :  solid;
	border-color : silver;
	padding: 3px;
	text-align: right;
	font-size: 90%;
	margin: 0 10px 3em 10px;
}

/*
1日の日記全体を囲む枠の設定
* /
div.day {
	padding : 1em;
	margin: 0;
}

/*
タイトル行全体の設定
* /
h2 {
	margin: 0;
	padding: 0.2em;
	border-width : 0 3px;
	border-style :  solid;
	border-color : red;
}

/*
日付の設定
* /
h2 span.date {
	font-style:normal;
	margin-left: 0.5em;
}

/*
タイトルの設定
* /
h2 span.title {
	font-size: 90%
}

/*
タイトルを除いた1日の日記本文全体の設定
* /
div.body {
	padding:  1px 1em;
	padding-bottom: 1px;
	margin: 0 0 1em 0;
}

/*
サブタイトルの設定
* /
h3 {
	font-size: 100%;
	margin: 1.5em 0 0 0;
	font-weight: bold;
}

/*
日記の本文(段落)の設定
* /
div.section p {
	margin-top: 0.5em;
	margin-bottom: 0.7em;
	margin-left: 1em;
	line-height: 1.4;
	text-indent: 1em;
}

/*
ツッコミ欄全体の設定
* /
div.comment {
	font-size: 90%;
	background-color: #444444;
	border-color: #000000;
	border-width: 1px 0 0 1px;
	border-style: solid;
	padding: 5px;
}

/*
ツッコミ欄タイトル行の設定
* /
div.comment div.caption {
	border-style: dotted;
	border-color: silver;
	border-width: 1px 0;
	margin: 0.5em 0em;
}

/*
ツッコミした人の名前の設定
* /

/*
ツッコミ欄の中の段落（インデントしない）
* /
div.comment p{
	text-indent: 0;
	margin-left: 0em ! important;
}

/*
リンク元リスト(短い方)の設定
* /
div.referer {
	text-align: right;
	font-size: small;
	border-style: solid;
	border-color: silver;
	border-width: 1px  0;
	padding: 2px;
	padding-bottom: 1px;
	margin-top: 8px;
}

/*
リンク元リスト(全体一覧)の設定
* /
div.refererlist {
	font-size: small;
	border-style: solid;
	border-color: silver;
	border-width: 1px 0;
	padding: 2px;
	padding-bottom: 1px;
}

/*
リンク元リストタイトルの設定
* /
div.refererlist div.caption {
	border-style: dotted;
	border-color: silver;
	border-width: 0 0 1px 0;
	margin: 1em 0em;
}

/*
リンク元リスト一覧の設定
* /
div.refererlist ul {
	margin-top: 0em;
}

/*
罫線の設定
* /
hr {
	border-style: solid;
	border-width: 2px 0px 0px 0px;
	border-color: #ddd;
}

/*
日々の日記のセパレータに使われる罫線の設定
* /
hr.sep {
	display: none;
}

/*
セミフッタの設定
* /
.sfooter {
	margin-left: 45px;
}

/*
フッタの設定
* /
div.footer {
	font-size: small;
	text-align: right;
	margin: 0px 45px;
}

/*
フォーム全体を囲む枠の設定
* /
div.form {
	padding: 0.5em 1em 0.5em 1em;
}

/*
入力フィールドの設定
* /
input.field {
	background-color: white;
}

/*
複数行入力フィールドの設定
* /
textarea {
	background-color: white;
}

/*
エラーメッセージ表示の設定
* /
p.message {
	text-align: center;
	font-size: large;
	background-color: red;
	color: white;
	padding: 8px;
}

/*
整形済みテキスト(preタグ)の設定
* /
pre {
	background-color:black;
	border-width : 1px;
	border-style :  solid;
	border-color : red;
	margin: 1em 1em;
	padding: 0.5em;

	white-space: -moz-pre-wrap; /* Mozilla */
	white-space: -pre-wrap;     /* Opera 4-6 */
	white-space: -o-pre-wrap;   /* Opera 7 */
	white-space: pre-wrap;      /* CSS3 */
	word-wrap: break-word;      /* IE 5.5+ */
}

/*
項目リストの設定
* /
div.body dl {
	margin-left: 2em;
}

div.body dt {
	margin-bottom: 0.2em;
	font-weight: bold;
}

div.body dd {
	margin-left: 1em;
	margin-bottom: 0.5em;
}

/*
引用
* /
blockquote{
	background-image: url("quiet_black.png");
	background-repeat:no-repeat;
	border-width : 0 0 0 3px;
	border-style :  solid;
	border-color : red;
	margin: 1em 2em;
	padding: 24px 12px 12px 12px;
}

/*
引用中の段落
* /
div.section blockquote p{
	text-indent: 0em;
	margin-left:0em;
}

/*
強調
* /
/*wifky*em{
	font-weight: bold;
	font-style: normal;
}*/

/*
より強い強調
* /
/* strong{
	color: black;
	background: white;
}*/

/*
隠し文字
* /
.hide{
	background-color: #dddddd;
}

/*
引用ソースの表示
* /
p.source{
	margin-top: 0em;
	margin-right: 1.5em;
	text-align: right;
	font-size:90%;
}

/*
ツッコミ省略版本文
* /
div.commentshort {
        margin-left: 0.5em;
}

span.commentator {
	font-weight:bold;
}

div.commentshort p {
        margin-top: 0.2em;
        margin-bottom: 0.2em;
        line-height: 1.2em;
}

/*
ツッコミ本体
* /
div.commentbody {
        margin: 0.5em;
        line-height: 1.2em;
}

/*
ツッコミした人の情報
* /
div.commentator {
	color: yellow;
}

/*
ツッコミ本文
* /
div.commentbody p {
        margin: 0.5em;
}

/*
フォームの設定
* /
div.form form {
        margin: 0em;
}

div.form div.caption {
        border-style: solid;
        border-color: silver;
        border-width: 0px 0px 1px 0px;
        margin: 0.5em;
}

div.form form.comment {
}

div.field {
        display: inline;
        margin-right: 2em;
}

form.comment input {
        background-color: white;
        margin-left: 0em;
}

div.textarea {
        display: block;
        vertical-align: top;
}

form.comment textarea {
        display: block;
        background-color: white;
        width: 30em;
        height: 5em;
}

div.button {
        display: block;
}

/*
更新フォーム
* /
form.update {
        padding-top: 0.5em;
        padding-bottom: 0.5em;
}

form.update input, form.update textarea, form.commentstat input {
        background-color: white;
}

form.update span.field {
        display: inline;
        margin-left: 0em;
        margin-right: 0.5em;
}

form.update div.field.title {
        display: block;
        margin-top: 1em;
}

form.update div.field.title input {
        margin-left: 0.5em;
}

form.update div.textarea {
        display: block;
        margin-top: 1em;
}

form.update textarea {
        display: block;
        margin-bottom: 1em;
        width: 35em;
        height: 15em;
}

form.update span.checkbox.hidediary {
        margin-left: 1em;
}

/*
ツッコミ状態変更フォーム
* /
div.comment form {
        margin-top: 0em;
}
<!-- timestamp: 2025-03-19 14:22:43 -->
<!-- comment(0):begin -->
<!-- comment not found -->
<!-- comment:end -->


<!-- ((on_nikky prevday)) --> | <!-- ((on_nikky nextday)) -->