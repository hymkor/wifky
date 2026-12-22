my $pref=[];

push( @$pref , { desc=>'Number of codes' , name=>'nhtmlcodes' , size=>2 } );
my $maxn=($main::config{nhtmlcodes} || 3);
$maxn > 100 and $maxn = 100;

for(my $i=0 ; $i < $maxn ; ++$i ){
    push( @{$pref} , 
	    { desc=>"htmlcode for ((html $i))" ,
	      name=>"htmlcode_$i" ,
	      size=>128
	    }
    );
}
$main::preferences{'Raw HTML codes'} = $pref;

$main::inline_plugin{html} = sub{
    my $session=shift;
    my $no=(shift || 0);

    $::config{"htmlcode_$no"};
};
