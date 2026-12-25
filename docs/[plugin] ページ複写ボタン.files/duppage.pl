$::inline_plugin{duppage} = sub {

    my $thispage=read_object($::form{p});
    $thispage =~ s/\(\(\s*(perl\s+)?duppage\s*\)\)//g;
    sprintf(<<HEREDOC
<form action="%s" method="post">
<p>
<input type="submit" value="Duplicate As"                  ></input>
<input type="text"   name="p"      value="New %s" size="40"></input>
<input type="hidden" name="honbun" value="%s"              ></input>
<input type="hidden" name="stamp"  value="%s"              ></input>
<input type="hidden" name="a"      value="Preview"         ></input>
<input type="hidden" name="encrlf" value="YES"             ></input>
<input type="hidden" name="admin"  value="admin"           ></input>
</p>
</form>
HEREDOC
 , $::me
 , $::form{p}
 , &yen($thispage)
 , &mtime('Not Exist Page')
);

};
