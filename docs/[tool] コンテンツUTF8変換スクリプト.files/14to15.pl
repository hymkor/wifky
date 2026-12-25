#!/usr/bin/perl

use strict;
use warnings;
use Encode;
use File::Copy;

binmode STDOUT,':encoding(cp932)';

my $eucjp=find_encoding('euc-jp');
my $utf8 =find_encoding('utf-8');

foreach my $srcdir (@ARGV){
    (my $dstdir=$srcdir) =~ s/\.dat((?:\.\w+)*)\/?$/.d$1/;

    mkdir $dstdir or die("$dstdir: already exists");

    opendir(my $dir,$srcdir) or die($!);
    while( my $fn=readdir($dir) ){
        my $srcfn= $srcdir.'/'.$fn;
        my $dstfn;

        next unless -f $srcfn;
        my @perm = stat(_);

        if( $fn =~ /^([0-9a-f]+)__([0-9a-f]+)$/ ){
            my ($title,$attach)=decode_fn($1,$2);
            $dstfn= $dstdir.'/'.join('__',encode_fn($title,$attach) );

            if( $attach =~ /^comment/ || $attach =~ /\.txt$/ ){
                print "[A] ";
                copy_ascii($srcfn,$dstfn);
            }elsif( $attach =~ /^book/ || $attach =~ /\.nst$/ ){
                print "[-] ";
                ; # no-operation
            }else{
                print "[B] ";
                copy_binary($srcfn,$dstfn);
            }
            printf "%s - %s\n" , $title , $attach;
        }elsif( $fn =~ /^[0-9a-f]+$/ ){
            my ($title)=decode_fn($fn);
            $dstfn = $dstdir.'/'.encode_fn($title);

            printf "[A] %s\n" , $title;
            copy_ascii( $srcfn , $dstfn );
        }elsif( $fn =~ /^\w+\.pl$/){
            printf "[Plugin] %s\n",$fn;
            $dstfn = "$dstdir/$fn";
            copy_binary($srcfn,$dstfn);
        }elsif( $fn =~ /^index.cgi$/ ){
            printf "[Config] %s\n",$fn;
            $dstfn = "$dstdir/$fn";
            copy_ascii( $srcfn , $dstfn );
        }

        if( defined $dstfn ){
            chmod $perm[2] & 0777,$dstfn;
            utime $perm[9] , $perm[9] , $dstfn;
        }
    }
    closedir($dir);
    if( -d "$srcdir/plugins" ){
        mkdir "$dstdir/plugins" or die("$dstdir/plugins: already exists");
        opendir(my $plugins,"$srcdir/plugins") or die($!);
        while( my $fn=readdir($plugins) ){
            if( -f "$srcdir/plugins/$fn" ){
                printf "[Plugin] plugins/%s\n",pack('h*',$fn);
                copy_binary( "$srcdir/plugins/$fn" , "$dstdir/plugins/$fn" );
            }
        }
        closedir($plugins);
    }
}

sub decode_fn{
    my @array=map{ $eucjp->decode(pack('h*',$_),Encode::FB_PERLQQ) } @_;
    wantarray ? @array : $array[0];
}

sub encode_fn{
    my @array=map{ unpack('h*',$utf8->encode($_,Encode::FB_PERLQQ)) } @_;
    wantarray ? @array : $array[0];
}

sub copy_ascii{
    my ($srcfn,$dstfn)=@_;
    open(my $src,'<',$srcfn) or dir("$srcfn: $!");
    die("$dstfn: already exists") if -f $dstfn;
    open(my $dst,'>',$dstfn) or die("$dstfn: $!");
    while( <$src> ){
        print{$dst} $utf8->encode(
            $eucjp->decode($_,Encode::FB_PERLQQ) ,
            Encode::FB_PERLQQ 
        );
    }
    close($src);
}

sub copy_binary{
    my ($srcfn,$dstfn)=@_;
    die("$dstfn: already exists") if -f $dstfn;
    copy( $srcfn , $dstfn );
}
