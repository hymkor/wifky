# use strict;use warnings;
$::action_plugin{raw}=sub {
    local *FP;
    open(FP,&title2fname($::form{p})) or die('Can not found the filename');
    binmode(FP);
    binmode(STDOUT);

    print  qq(Content-Type: text/plain\r\n);
    printf qq(Content-Length: %d\r\n),( stat(FP) )[7];
    printf qq(Last-Modified: %s, %02d %s %04d %s GMT\r\n) ,
                (split(' ',scalar(gmtime((stat(FP))[9]))))[0,2,1,4,3];
    print  qq(\r\n);
    print <FP>;
    close(FP);
    exit(0);
};
