
$::inline_plugin{iframe}=sub{
    my $session=shift;
    if( &is_frozen( $session->{title} ) ){
	my $argv=$session->{argv};
	$argv =~ s/\&quot;/"/g;
	&verb( "<iframe $argv></iframe>" );
    }else{
	&verb('<blink>!! THIS PAGE IS NOT FROZEN PAGE, SO IGNORE ((iframe ' .
		$session->{argv} . '))</blink>');
    }
};
