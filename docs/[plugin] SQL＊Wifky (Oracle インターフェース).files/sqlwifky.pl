package wifky_oracle;

$main::preferences{Oracle} = [
    { 'desc'=>'ORACLE_BASE', name=>'oracle_base', type=>'text', size=>40 } ,
    { 'desc'=>'ORACLE_HOME(relative path from oracle_base)', name=>'oracle_home', type=>'text', size=>40 } ,
    { 'desc'=>'SID', name=>'oracle_sid', type=>'text', size=>40 } ,
    { 'desc'=>'user', name=>'oracle_user', type=>'text', size=>40 } ,
    { 'desc'=>'password', name=>'oracle_passwd', type=>'password', size=>40 } ,
    { 'desc'=>'max rows', name=>'oracle_max_rows', type=>'text' , size=>3 },
];

my $ORACLE_BASE=$ENV{'ORACLE_BASE'} = 
    $main::config{oracle_base} ;
my $ORACLE_HOME=$ENV{'ORACLE_HOME'} = 
    $ORACLE_BASE . '/' . $main::config{oracle_home} ;
$ENV{'ORACLE_SID'} = $main::config{oracle_sid};
$ENV{'NLS_LANG'} = 'Japanese_Japan.JA16EUC';
$ENV{'ORA_NLS33'} = "$ORACLE_HOME/ocommon/nls/admin/data";
$ENV{'PATH'} .=":$ORACLE_HOME/bin";
$ENV{'ORACLE_DOC'}="$ORACLE_HOME/doc";

$ENV{CLASSPATH}
	= "$ORACLE_HOME/JRE:$ORACLE_HOME/jlib:$ORACLE_HOME/rdbms/jlib:$ORACLE_HOME/network/jlib:$ORACLE_HOME/jdbc/lib/classes12.zip:$ORACLE_HOME/jdbc/lib/nls_charaset12.zip";
$ENV{LD_LIBRARY_PATH} .= ":$ORACLE_HOME/lib:$ORACLE_HOME/ctx/lib:$ORACLE_HOME/jdbc/lib";

use DBI;

%::varlist=();

sub init{
    unless( defined($::conn) ){
	$::conn = DBI->connect(
	    'dbi:Oracle:'.$main::config{oracle_sid},
	    $main::config{oracle_user} ,
	    $main::config{oracle_passwd} )
	or die("!can not connect to $main::config{oracle_user}!");
	$::conn->do(
	    "alter session set nls_date_format='YYYY/MM/DD HH24:MI:SS'"
	);
    }
    0;
}
$main::inline_plugin{'sql'} = sub { &select($_[0]->{argv}); };
sub select{
    my $sql =$_[0];
    &init();

    my @bind=();
    my $completed=1;
    while( $sql =~ /\:(\w+)/ ){
	$::varlist{ $1 } = 1;
	if( defined($main::form{$1}) && length($main::form{$1}) > 0 ){
	    push( @bind , $main::form{$1} );
	}else{
	    push( @bind , undef );
	    $completed = 0;
	}
	$sql = $` . '?' . $';
    }
    unless( $completed ){
	my $s = $_[0];
	$s =~ s/\:(\w+)/sprintf('<input type="text" name="%s" value="%s" title=":%s">' ,$1,&main::enc($main::form{$1}),$1)/ge;
	$s =~ s/\n/<br>\n/g;
	return sprintf('<form action="%s" method="post"
	    ><input name="p" type="hidden" value="%s"
	    >%s<br><input type="submit" value="QUERY"></form>'
	    , $main::me , &main::enc($main::form{p}) , $s );
    }

    my $statement = $::conn->prepare(&main::denc($sql))
	or return '<pre><blink>bad sql:<br>'.$sql.'</blink></pre>';
    
    for(my $i=0;$i<=$#bind;++$i){
	$statement->bind_param($i+1,$bind[$i]);
    }

    $statement->execute();
    my $html='<table class="selectoracle"><tr><th>' .
	join('</th><th>' , @{$statement->{NAME}}) .
	'</th></tr>' ;

    my $count=$main::config{oracle_max_rows};
    $count !~ /^\d+$/ and $count = 10;
    while( my @row = $statement->fetchrow_array() ){
	if( --$count < 0 ){
	    $html .= '<tr>' . ('<td align="center">:</td>' x $#row) . '<tr>';
	    last;
	}
	$html .= '<tr>';
	for(my $i=0 ; $i <= $#row ; ++$i ){
	    $html .= sprintf('<td title="%s">%s</td>'
			, $statement->{NAME}[$i]
			, defined($row[$i]) 
			    ? &main::enc($row[$i]) 
			    : '<i>Null</i>' 
		    );
	}
	$html .= '</tr>';
    }
    $statement->finish;
    $html .= '</table>';
    $html;
}

$main::inline_plugin{varlist} = sub {
    sprintf('<form action="%s" method="post"
	><input name="p" type="hidden" value="%s"
	><table><tr><th>variable</th><th>value</th></tr><tr>'
	    , $main::me , &main::enc($main::form{p})
    ) .
    join('</tr><tr>' , map(
	sprintf('<td>:%s</td><td><input type="text" name="%s" value="%s"></td>'
	    , &main::enc($_) , &main::enc($_) , &main::enc($main::form{$_}) )
	    , sort keys %::varlist 
	) 
    ) . 
    '</tr></table><input type="submit" value="QUERYALL"></form>' ;
};

$main::action_plugin{execsql} = sub {
    &init;
    my $sql = $main::form{sql};
    my @val = map( $main::form{$_},
		    sort grep(/^v\d+$/,keys %main::form) );
    $::conn->do( $sql , {} , @val );
    &main::transfer_page;
};


END{
    $::conn and $conn->disconnect();
    undef $::conn;
}
