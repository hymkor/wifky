package vote;
$main::action_plugin{vote} = sub {
    my @result = &load_vote;
    ++$result[ $main::form{pp} ];
    &main::write_object($main::form{p} , 'vote.csv', join(',',@result) );
    &main::transfer_page;
};

$main::inline_plugin{vote} = sub {
    my @title  = @_[1..$#_];
    my @result = &load_vote;
    $#result = $#title;

    my $buf=qq(<div class="vote">
<table class="vote"><tr><th>Plan</th>
<th colspan="2">Points(Graph)</th><th>vote</th></tr>);
    for(my $i=0 ; $i <= $#title ; ++$i ){
	defined($result[$i]) or $result[$i] = 0;
	$buf .= sprintf('<tr><td>%s</td>
<td align="right">%d</td><td>%s</td>
<td align="center"><a href="%s?a=vote;p=%s;pp=%d"
>++</a></td></tr>'
	    , &main::enc($title[$i])
	    , $result[$i]
	    , 'o'x $result[$i]
	    , $main::me 
	    , &main::percent( $main::form{p} )
	    , $i
	);
    }
    $buf .= '</table></div>';

    $buf;
};

sub load_vote{
    my $result = (&main::read_object($main::form{p},'vote.csv') || '');
    my @result = split(/,/,$result);
    @result;
}

sub save_vote{
    $result = join(',',@result);
    &main::write_object($main::form{p},'vote.csv',$result);
}
