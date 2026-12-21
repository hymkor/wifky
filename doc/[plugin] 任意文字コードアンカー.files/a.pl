package wifky::url;
use strict;
use warnings;
use Encode;

$::inline_plugin{a} = sub{
    my $etc  = shift;
    my $code = 'utf8';

    if( $_[0] && $_[0] eq '-u' ){
        $code = 'utf8';
        shift;
    }elsif( $_[0] && $_[0] eq '-s' ){
        $code = 'shiftjis';
        shift;
    }elsif( $_[0] && $_[0] eq '-e' ){
        undef $code;
        shift;
    }

    my ($url,$alt)=@_;
    $alt ||= $url;

    Encode::from_to($url,'eucjp',$code) if $code;

    $url =~ s/[^-\w\.\!\~\*\'\(\)\;\/\?\:\@\&\=\+\$\,\%\#]/
                    sprintf('%%%02X',ord($&))/eg;

    qq{<a href="$url">$alt</a>};
};
