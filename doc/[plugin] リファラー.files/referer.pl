package wifky_referer;

$main::inline_plugin{'referer'} = sub {
    my $session=shift;
    my @exclude=@_;
    my @title=($main::form{'p'} || 'FrontPage' , 'referer.txt' );
    my $ref=$ENV{'HTTP_REFERER'};

    my @lines=split(/\n/,&main::read_object(@title));
    if( defined($ref) && 
	length($ref) > 0 && 
	$ref !~ /$main::me\?[aq]=/ &&
	scalar(grep(index($ref,$_) >= 0 , @exclude)) <= 0 )
    {
	my $found=0;
	foreach my $line ( @lines ){
	    my ($cnt,$site)=split(/\t/,$line,2);
	    if( $site eq $ref ){
		$found = 1;
		$line = sprintf("%4d\t%s",$cnt + 1,$site);
		last;
	    }
	}
	unless( $found ){
	    push(@lines,sprintf("%4d\t%s",1,$ref));
	}
	&main::write_object(@title,join("\n",reverse sort @lines));
    }
    '<ul class="referer">' .
    join("\r\n",map('<li>'.&::enc($_).'</li>',@lines) ) .
    '</ul>';
};

1;
