# bigpresen : クリックで進行する「高橋メソッド」風巨大文字プレゼンテーションを挿入
#
# ((bigpresen 幅x高さ<改行>スライド1<改行>スライド2<改行>スライド3… ))
#  パラメタ :
#     幅x高さ : 幅と高さの数値を英小文字の x で連結します。
#               省略可能です(480x320 とみなされます)。
#     スライドn：n 番目のスライドの文字列リストします。
#                   パラメータ中の <改行> → スライドの区切り
#                   パラメータ中の <空白> → スライド中の改行
#               とみなされます。
#
# 当プラグインは、豪田まりぽ氏が tDiary 用に製作されたプラグイン bigpresen.rb を
# wifky 向けに移植したものです。JavaScript 部分・基本ロジックの著作権は豪田氏に
# 属しますが、当移植版についての問合せは、葉山 薫までお願い致します。
#
#
# bigpresen.rb $Revision: 1.02 $
#     Copyright (c) 2006 Maripo Goda 
#     mailto:madin@madin.jp
#     Document URL http://www.madin.jp/works/plugin.html
#     You can redistribute it and/or modify it under GPL2.
#
# diffences between bigpresen.pl and bigpresen.rb
#     Copyright (c) 2006 Kaoru Hayama
#     mailto:iyahaya@nifty.com
#     Document URL http://wifky.sourceforge.jp/

push(@main::html_header , <<HERE );
<script type="text/javascript">
<!--
function countLength (str) {
        len = 0;
        for (i = 0; i < str.length; i++) {
                len++;
                if (escape(str.charAt(i)).length > 3) {
                        len++
                }
        }
        return Math.max(len,1);
}
// -->
</script>
HERE

$main::inline_plugin{bigpresen} = sub {
        my ($session)=@_;
        my $str = $session->{argv};
        $str =~ s|\a((?:[0-9a-f][0-9a-f])*)\a|pack('h*',$1)|ges;
        $str =~ s/\<[^\>]*\>//g;
        my $width  = 480;
        my $height = 320;

        my @presen_ary = split(/\n+/,$str);
        if( $presen_ary[0] =~ /(\d+)x(\d+)/ ){
            ($width,$height) = ($1,$2);
            shift(@presen_ary);
        }
        my $scriptID = substr('bp'.crypt($str,'takahashi'),2,4);

        grep( s/ +/<br>/g , @presen_ary );
        my $presen_str = join(',',map(qq("$_"),@presen_ary));
<<HTML;
<script type="text/javascript">
<!--
t${scriptID} = 0;
w${scriptID} = ${width};
h${scriptID} = ${height};
msg${scriptID} = new Array(${presen_str});
function ${scriptID} () {
        if (t${scriptID} < msg${scriptID}.length) {
                msgArr = msg${scriptID}[t${scriptID}].split('<br>');
                maxPx = h${scriptID}*0.8;
                debug = "";
                for (t = 0; t < msgArr.length; t++) {
                        maxPx = Math.min(maxPx, w${scriptID}*2*0.9/countLength(msgArr[t]));
                }
                maxPx=Math.min(maxPx, Math.floor(h${scriptID}*0.8/msgArr.length));
                document.getElementById("${scriptID}").innerHTML = msg${scriptID}[t${scriptID}] ;
                document.getElementById("${scriptID}").style.fontSize=maxPx+"px";
                document.getElementById("${scriptID}").style.top=
                        ((h${scriptID}-(maxPx * msgArr.length))/2)+"px";
                t${scriptID}++;
        }
        else {
                t${scriptID} = 0;
                document.getElementById("${scriptID}").innerHTML="《REPLAY》";
                document.getElementById("${scriptID}").style.fontSize='100%';
                document.getElementById("${scriptID}").style.top='50%';
        }
}

-->
</script>
<noscript><p>JavaScript Required.</p></noscript>
<div class="bigpresen" style="text-align:center; position:relative; width:${width}px; height:${height}px; background:#fff;border:ridge 4px #ccc;" onclick="${scriptID}()">

<span id="${scriptID}" style="width:100%; position:absolute; top:50%; left:0; line-height:100%; color:black; font-family:'ＭＳ Ｐゴシック', sans-serif;">《START》</span>

</div>
HTML
};

1;
