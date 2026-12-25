# use strict; use warnings;

$::action_plugin{onlybody} = sub{
    my $title =$::form{p} || $::config{FrontPage};
    local $::config{CSS}=($::form{css} || $::config{onlybody_CSS});
    (*::myurl,*::old_myurl_raw)=(*::new_myurl_raw,*::myurl);
    $::menubar_printed = 1;
    &print_header();
    &begin_day( $title );
    &print_page( title=>$::form{p} , index=>1 , main=>1 );
    &end_day();
    &print_footer();
};
$::preferences{'OnlyBody Mode'}=[
    { desc=>'Pagename(s) for CSS (1-line for 1-page)' ,
      name=>'onlybody_CSS' , type=>'textarea' , rows=>2 }
];
sub new_myurl_raw{
    my ($cgiprm,$sharp)=@_;
    $cgiprm->{a}='onlybody';
    &::old_myurl_raw($cgiprm,$sharp);
};
