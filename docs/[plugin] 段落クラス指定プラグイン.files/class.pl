unshift( @main::block_syntax_plugin ,
    sub {
        my ($text,$session)=@_;
        return 0 if $text !~ /\A\s*\.(\w+)/s;

        my $class=$1;
        my (undef,$body)=split(/\r?\n/,$text,2);
        &main::puts( "<div class=\"$class\">" );
        foreach my $proc (@main::block_syntax_plugin){
            $proc->($body,$session) and last;
        }
        &main::puts( '</div>' );
        1;
    }
);
