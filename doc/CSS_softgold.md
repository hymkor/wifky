## CSS_softgold

<!-- source: 343535f537f6664776f6c646 -->
<!-- timestamp: 2006-02-25 09:42:00 -->
/* tDiary soft-gold スタイル

当 CSS は、tDiary 用に kosaka 氏が作られた、Soft-gold テーマを
hayama が base.css とマージ、wifky 用に若干の修正を加えたものです。
| サイドバー  |  対応 
|--|--
| 設定変更   |  「sidebar in mainframe」ON 
| オリジナル  |   http://www.tdiary.org/theme/themebench.rhtml?theme=soft-gold 

``  */

/* wifky append */

div.day table td,
div.day table th{
    border-color:#960;
    border-width:0px 1px 1px 0px;
    border-style:solid;
}

.centering{
    font-size:x-large;
    color:#960;
}

/*
shared style sheet for tDiary.

Copyright (C) 2001-2005, TADA Tadashi <sho@spc.gr.jp>
You can redistribute it and/or modify it under GPL2.
*/

/*
nyear
*/
h2 span.nyear {
	font-size: small;
}

/* 
calendar2 plugin
*/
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
*/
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
*/
p.source{
	margin-right: 1.5em;
	text-align: right;
	font-size:90%;
	font-style: italic;
}

/*
amazon plugin
*/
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
*/
img.photo {
	float: right;
	margin: 0.5em;
}

/*
calendar3 plugin
*/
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
*/
.highlight {
	color: #000;
	background: #ffff66;
}

/*
calendar2 plugin
*/
td.calendar-day img {
	width: 25px;
	height: 25px;
	border: 0;
}

/*
sidebar lists
*/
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
*/

/*
category_to_tag plugin
*/
div.day div.tags {
	font-size: 80%;
	text-align: right;
}

/*
recent_list plugin (obsolute)
*/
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







@charset "euc-jp";
/*
Title: Soft-gold
Revision: $Revision: 1.1 $
Author: kosaka
Access: kosaka@tnat.net
License: GPL
Comment: 

Copyright 2005 (C) by KOSAKA Takashi <kosaka@tnat.net>
validated by W3C.
*/

body {
	font-family:Verdana,Geneva,Arial,Sans-serif;
	background-color:#ffc;
}

hr.sep {
	display:none;
}

/* ---------- link ---------- */
a:link,a:visited {
	text-decoration:none;
	color:#960;
}

a:hover {
	text-decoration:underline;
}
/* ----- Sidebar ----- */
div.main {
	margin-left: 200px;
}

div.main form {
	margin:0 0 0 2em;
}

div.sidebar {
	color:#960;
	position: absolute;
	top : 0.5em;
	left: 0.5em;
	width:200px;
	font-size:80%;
}


/* ---------- h1-h4 ---------- */
h1 {
	color:#960;
	text-align:right;
	font-size:130%;
}

h2 {
	color:#960;
	border-bottom:1px #960 solid;
	padding-bottom:3px;
	/* margin:0; * 2006.01.22 hayama cut */
	font-size:100%;
}

h3 {
	color:#960;
	font-size:110%;
}

span.canchor {
	font-size:80%;
}

span.sanchor {
	background-image: url(aicon_138.gif);
	background-position:bottom right;
	background-repeat: no-repeat;
	padding: 10px 10px 0px 0px;
	background-color: transparent;
	font-size: 1px;
}

div.weather {
	text-align:right;
	font-size:80%;
	padding-top:3px;
}

/* ---------- adminmenu ---------- */
span.nyear {
	font-weight:normal;
}

div.weather {
	margin:0 5px 0 0;
}

div.adminmenu{
	text-align:right;
	font-size:90%;
}

/* ---------- Section ---------- */
div.day {
	background-color:#FFFFF0;
	padding:1em;
	margin:1em 0 1em 0;
	border: #960 solid 1px;
}

div.body {
	margin-bottom:1em;
}

div.section {
	margin:0 2em 1em 1em;
}

div.section p {
	line-height:1.7em;
	margin-left:1.3em;
}

div.section li{
	line-height:1.5em;
}

div.section pre, div.section blockquote {
	margin:0;
	padding:5px;
	line-height:1.5em;
	background-color:#FF9;
	margin-left:1.5em;
}

div.section blockquote {
	font-style:italic;
}

/* ---------- Caption ---------- */
div.caption {
	font-size:90%;
	margin-bottom :5px;
	padding-bottom:3px;
	border-bottom:1px #960 solid;
}

/* ---------- Comment ---------- */
div.commentshort p {
	line-height:1.5em;
	margin:0 0 2px 1.8em;
	font-size:90%;
}

div.commentbody  {
	margin:1em 0 0 1em;
}

div.commentbody p  {
	line-height: 1.5em;
	margin:0.5em 0 1em 1.5em;
}

.commentator {
	color:#960;
	font-weight:bold;
}

/* ---------- Referer ---------- */
div.refererlist {
	font-size:90%;
	margin:1em 0 1em 0;
}

div.refererlist ul {
	line-height:1.5em;
}

div.referer {
	font-size:90%;
	text-align:right;
}

/* ---------- Image ---------- */
img {
	border:0;
}

img.right{
	float:right;
	margin-left:10px;
}

img.amazon{
	float:right;
	margin-top:1em;
	margin-left:5px;
}

img.bk1 {
	margin-right:10px;
}

/* ---------- Plugin ---------- */
span.blogmap {
	font-weight:normal;
	margin-left:5px;
}

div.footnote {
	margin:3em 2em 3em 2em;
	text-align:right;
}

span.footnote {
	margin: 0 2px 0 1px;
	vertical-align:super;
}

em {
	font-style:normal;
	font-weight:bold;
}

.highlight {
	background-color:#ff9;
	font-weight:bold;
	color:#960;
}

div.footer {
	font-size:90%;
}

/*
 ``

<!-- timestamp: 2025-03-19 14:22:43 -->
<!-- comment(0):begin -->
<!-- comment not found -->
<!-- comment:end -->


<!-- ((on_nikky prevday)) --> | <!-- ((on_nikky nextday)) -->