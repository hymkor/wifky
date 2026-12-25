$main::syntax_engine = sub{
    my ($html,$session)=@_;

    # 見出し
    $$html =~ s/^!!!(.*)$/<h3>$1<\/h3>/gm;
    $$html =~ s/^!!(.*)$/<h4>$1<\/h4>/gm;
    $$html =~ s/^!(.*)$/<h5>$1<\/h5>/gm;

    # 改行
    $$html =~ s/(\r?\n)+/<br \/>\n/g;

    # 自動リンク
    $$html =~ s/($main::RXURL)/<a href="$1">$1<\/a>/g;

    # 添付ファイル or 画像
    $$html =~ s|&lt;&lt;\{([^\}]+)\}|
	exists $session->{attachment}->{$1}
	? $session->{attachment}->{$1}->{tag} : "<blink>$&</blink>" |ge;

    &main::puts( $$html );
};
