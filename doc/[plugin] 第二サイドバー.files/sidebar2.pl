my $sidebar2=<<'HERE';
<div class="sidebar2">
%{Sidebar2}
</div><!-- sidebar2 -->
HERE

$::user_template = $sidebar2 . $::user_template;
$wifky::nikky::template = $sidebar2 . $::wifky::nikky::template;

$::final_plugin{'100_sidebar2'} = sub {
    @::outline = grep{ $_->{title} ne 'Sidebar2' } @::outline;
};

my $css=\$::default_contents{&::title2fname('CSS')};

$$css =~ s/div\.sidebar\{.*?\}/div.sidebar{float:right; width:20% ; word-break: break-all;font-size:90%}/;
$$css =~ s/div\.main\{.*?\}/div.main{ float:left; width:50% }/;
$$css .= 'div.sidebar2{float:left; width:20% ; word-break: break-all;font-size:90%;margin-right:5%}';
