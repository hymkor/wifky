package wifky::recentsec;

# use strict; use warnings;

$::inline_plugin{recentsec} = sub{
    my (undef,$number)=@_;
    my @entry;
    foreach my $p ( &::ls_core( { t=>1 , r=>1 , number=>($number||3)} ) ){
        my $text=&::read_object($p->{title});
        my @outline;
        foreach( split(/\r?\n\r?\n/,$text) ){
            if( /\A\s*\<\<([^<].*?)\>\>\s*\Z/s || /\A\s*\!\!\!([^\!].*)\Z/s ){
                my $midashi = &::preprocess($1);
                $midashi =~ s/\<[^\>]*\>//g;
                push( @outline ,
                      &::anchor( $midashi , 
                          { p=>$p->{title} },
                          {},
                          "#p".(2+$#outline) 
                      )
                );
            }
        }
        push(@entry,
            &::anchor($p->{title} ,
                      { p=>$p->{title} }). &mklist( \@outline ,
                      'recentsec1')
        );
    }
    &mklist( \@entry , 'recentsec' );
};

sub mklist{
    my ($entry,$class)=@_;
    if( @{$entry} ){
        qq'<ul class="$class"><li>'.join('</li><li>',@{$entry}).'</li></ul>';
    }else{
        '';
    }
}
