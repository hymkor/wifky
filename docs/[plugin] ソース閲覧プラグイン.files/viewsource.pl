use strict;use warnings;

$::preferences{'viewsource.pl'} = [
    {
        desc=>'Pagename pattern' ,
        name=>'viewsource_pagepattern' ,
        type=>'textarea' ,
    }
];

if( exists $::form{p}  &&
    grep( $_ && index($::form{p},$_)==0 ,
          split(/\s+/,$::config{viewsource_pagepattern}||'')) )
{
    $::action_plugin{viewsource} = sub{
        local *FP;
        my $fn=&title2fname($::form{p});
        open(FP,$fn) or die('Can not found the filename');
        binmode(FP);
        binmode(STDOUT);

        print  qq(Content-Disposition: attachment; filename="$::form{p}"\r\n);
        print  qq(Content-Type: text/plain; charset=$::charset\r\n);
        printf qq(Content-Length: %d\r\n),( stat(FP) )[7];
        printf qq(Last-Modified: %s, %02d %s %04d %s GMT\r\n) ,
                    (split(' ',scalar(gmtime((stat(FP))[9]))))[0,2,1,4,3];
        print  qq(\r\n);

        local $/;undef $/;
        print <FP>;
        close(FP);
        exit(0);
    };
    $::menubar{'299_Source'} = 
        &::anchor('Source',{a=>'viewsource',p=>$::form{p}},{rel=>'nofollow'} );

    $::inline_plugin{viewsource} = sub{
        my $phrase=$_[0]->{argv} || 'Download this source';
        &::anchor( $phrase , { p=>$::form{p} , a=>'viewsource' } );
    };
}
