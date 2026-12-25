#use strict; use warnings;
package wifky::loadavg;
$::inline_plugin{loadavg} = sub {
    local *LOADAVG;
    open(LOADAVG,"</proc/loadavg") or die('can not open /proc/loadavg');
    my ($one,$five,$fifteen)=split(/\s+/,<LOADAVG>);
    close(LOADAVG);
    &graph($one     , 'loadavg_1' ) .
    &graph($five    , 'loadavg_5' ) .
    &graph($fifteen , 'loadavg_15') ;
};

sub graph{
    my ($n,$class)=@_; $n = int($n*10);
    sprintf('<div class="%s">%s</div>' ,
        $class , '||||||||||&thinsp;' x ($n/10) . '|'x($n%10) );
}
