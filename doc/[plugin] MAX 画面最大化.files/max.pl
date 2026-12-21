
$main::action_plugin{max} = sub{
    unless( exists $main::form{p} ){
	$main::form{p} = 'FrontPage';
    }
    &main::print_header( divclass=>'max' , menubar=>'no' );
    &main::putenc( '<h1>%s</h1>' , $main::form{p} );
    &main::print_page( title=>$main::form{p} , class=>'body');
    &main::puts('</div></body></html>');
};

unless( exists $::form{a} ){
    my $url=&title2url($::form{p} || 'FrontPage');
    push( @main::menubar 
	, qq(<a href="$url;a=max" rel="nofollow">Max</a>) );
}

1;
