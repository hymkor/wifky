#!/usr/local/bin/perl

### ---- configuration ----
my $password = "";
### -----------------------

my $me = "wifky.pl";
my $here = "/cgi-bin";
($here,$me) = &whoami();
my $pagedir="${here}/page";
my $e_honbun;
my $e_title;
my $pagepath;
my $version = "0.01";
my $print="";

binmode(STDOUT);

if( ! -d $pagedir ){
    mkdir $pagedir,0777;
}

my %form = &read_param();

eval{
    if( ! exists $form{"title"} ){
	&action_list;
    }else{
	$e_honbun=&enc( $form{"honbun"} );
	$e_title =&enc( $form{"title"}  );
	$pagepath=sprintf("%s/%s",$pagedir,unpack("h*",$form{"title"}) );

	if( $form{"Submit"} eq "Submit" ){
	    my $s = $form{"password"};
	    $s =~ s/^\s+//; $s =~ s/\s+$//;
	    if( $s eq $password ){
		&action_submit;
	    }else{
		&action_preview;
	    }
	}elsif( $form{"Preview"} eq "Preview" ){
	    &action_preview;
	}elsif( $form{"Edit"} eq "Edit" ){
	    &action_edit;
	}else{
	    &action_view;
	}
    }
};
if( $@ ){
    $print = "";
    &print_header("Error");
    my $e_err=&enc($@);
    &puts("<pre>Error = ${e_err}</pre>");
    &print_footer;
    &flush;
}else{
    &flush;
}
exit 0;

sub puts{
    $print .= shift;
    $print .= "\r\n";
}
sub flush{
    print $print;
}

sub read_param{ 
    my %form;
    my $query_string;
    if( exists $ENV{'REQUEST_METHOD'} && $ENV{'REQUEST_METHOD'} eq "POST" ){
	read(STDIN, $query_string, $ENV{'CONTENT_LENGTH'});
    } else {
	if( exists $ENV{'QUERY_STRING'} ){
	    $query_string = $ENV{'QUERY_STRING'};
	}else{
	    $query_string = "";
	}
    }
    my @param = split(/&/, $query_string);
    foreach $p (@param){
	my ($name, $value) = split(/=/, $p);
	$value =~ s/\+/ /g;
	$value =~ s/%([0-9a-fA-F][0-9a-fA-F])/pack("C", hex($1))/eg;

	$form{$name} = $value;
    }
    %form;
}
sub enc{ 
    my $s = shift;
    $s =~ s/&/\&amp;/g;
    $s =~ s/</\&lt;/g;
    $s =~ s/>/\&gt;/g;
    $s =~ s/"/\&quot;/g;
    $s =~ s/\r//g;
    $s;
}
sub whoami{ 
    my $here;
    my $me;

    my @here=split(/[\/\\]/,$0);
    $me = pop(@here);
    if( $#here < 0 ){
	$here = "."
    }else{
	$here = join("/",@here);
    }
    ($here,$me);
}

sub print_form{ 
    my $e_title  = shift;
    my $e_honbun = shift;
    &puts(qq(<form action="${me}" method="post">));
    &puts(qq(Title: <input type="text" size="40" name="title" value="${e_title}"></input>));
    &puts(qq(<br>));
    &puts(qq(<textarea cols="80" rows="25" name="honbun">${e_honbun}</textarea>));
    &puts(qq(<br>));
    &puts(qq(Password: <input type="password" name="password" value=""></input>));
    &puts(qq(<input type="submit" name="Preview" value="Preview"></input>));
    &puts(qq(<input type="submit" name="Submit" value="Submit"></input>));
    &puts(qq(</form>));
}

sub print_header{
    &puts(qq(Content-type: text/html;charset=Shift_JIS));
    &puts("Pragma: no-cache");
    &puts("Cache-Control: no-cache");
    &puts('');
    &puts(qq(<html>));
    &puts(qq(<head>));
    &puts(qq(  <meta http-equiv="Content-Type" content="text/html; charset=Shift_JIS">));
    &puts(qq(  <title>Wifky.pl</title>));

    &puts(qq(</head>));
    &puts(qq(<body>));
    &puts(qq(<p class="adminmenu">));
    &puts(qq(    <span class="adminmenu"><a href="${me}">FrontPage</a></span>));
    &puts(qq(</p>));
}
sub print_footer{
    &puts("<br>wifky.pl ${version} (c) 2005 by Hayamadas and his friends.");
    &puts("</body></html>");
}


sub action_list{
    &print_header("Front Page");
    my @list=();
    opendir(DIR,$pagedir);
    while( my $dir=readdir(DIR) ){
	my $name=pack("h*",$dir);
	if( ! -d $dir ){
	    push(@list,$name);
	}
    }
    closedir(DIR);
    &puts("<ul>");
    foreach my $name (sort @list){
	&puts(qq(<li><a href="$me?title=${name}">${name}</a></li>));
    }
    &puts("</ul>");
    &puts(qq(<form action="$me" method="post">));
    &puts(qq(New page: <input type="text" name="title" value="" cols="40"></input>));
    &puts(qq(<input type="submit" name="Edit" value="Edit"></input>));
    &puts(qq(</form>));
    &print_footer;
}


sub action_submit{
    open(FP,">${pagepath}");
	print FP $form{'honbun'};
    close(FP);
    my $e_url="$me?title=${e_title}";
    &puts(qq(Content-type: text/html));
    &puts(qq());
    &puts(qq(<html>));
    &puts(qq(<head>));
    &puts(qq(    <!-- meta http-equiv="refresh" content="1;URL=${e_url}"-->));
    &puts(qq(    <title>${e_title}</title>));
    &puts(qq(</head>));
    &puts(qq(<body>));
    &puts(qq(    <a href="${e_url}">Not Moving </a>));
    &puts(qq(</body>));
    &puts(qq(</html>));
    &print_footer;
}

sub action_preview{
    &print_header();
    &syntax_engine( $e_honbun );
    &print_form($e_title,$e_honbun);
    &print_footer;
}

sub action_edit{
    &print_header();
    open(FP,"<${pagepath}");
    my @honbun = <FP>;
    $e_honbun = &enc(join("",@honbun));
    close(FP);
    &syntax_engine( $e_honbun );
    &print_form($e_title,$e_honbun);
    &print_footer;
}

sub action_view{
    &print_header();
    open(FP,"<${pagepath}");
	my @honbun = <FP>;
	$e_honbun = &enc(join("",@honbun));
    close(FP);
    &syntax_engine( $e_honbun );
    &puts(qq(<form action="$me" method="post">));
    &puts(qq(    <input type="hidden" name="title" value="${e_title}"></input>));
    &puts(qq(    <input type="submit" name="Edit" value="Edit"></input>));
    &puts(qq(</form>));
    &print_footer;
}

sub preprocess{
    my $text = shift;
    $text =~ s|(http\:[^\"\{\s]+)\{([^\}]+)\}|<a href="\1" target="_blank">\2</a>|g;
    while( $text =~ m|wifky\:([^\"\s]+)| ){
	my $pre =$`; my $post  =$'; my $title =$1;
	$text = sprintf(qq(%s<a href="%s?title=%s">%s</a>%s) ,
		           $pre , $me , &enc($title) , $title , $post);
			
    }
    $text;
}

sub syntax_engine{
    my $body = shift;
    my $cont = 0;
    my $section = 0;
    my $subsection = 0;

    ### &puts("<pre>${body}</pre>");

    &puts("<h1>${e_title}</h1>");

    my @fragment = split(/\r?\n\r?\n/,$body);
    foreach my $fragment (@fragment){
	if( $cont == 1 || $fragment =~ m|\A\s*\&lt;pre&gt;|i ){
	    if( $fragment =~ m|&lt;/pre&gt;\s*\Z|i ){
		$fragment =~ s|&lt;/pre&gt;\s*\Z|</pre>|i;
		$cont = 0;
	    }else{
		$cont = 1;
	    }
	    $fragment =~ s|\A\s*\&lt;pre&gt;|<pre>|i;
	    &puts( $fragment );
	    &puts( '' );
	}elsif( $fragment =~ /\A\s*\*/ ){
	    ### <UL>...</UL> block ###
	    my $ul = &preprocess($');
	    my @ul = split(/\n[ \t]*\*/,$ul);
	    &puts("<ul>\n");
	    foreach my $li (@ul){
		&puts("<li>${li}</li>\n");
	    }
	    &puts("</ul>\n");
	}elsif( $fragment =~ /\A\s*\+/ ){
	    ### <OL>...</OL> block ###
	    my $ol = &preprocess($');
	    my @ol = split(/\n[ \t]*\+/,$ol);
	    &puts("<ol>\n");
	    foreach my $li (@ol){
		&puts("<li>${li}</li>\n");
	    }
	    &puts("</ol>\n");
	}elsif( $fragment =~ /\A\&lt;\&lt;\&lt;([^\>]*)\&gt;\&gt;&gt;\Z/ ){
	    my $s=$1;
	    if( $s =~ /^\+/ ){
		++$subsection;
		$s = sprintf("%d.%d %s",$section,$subsection,$');
	    }
	    &puts("<h3>$s</h3>");
	}elsif( $fragment =~ /\A\&lt;\&lt;([^\>]*)\&gt;\&gt;\Z/ ){
	    my $s=$1;
	    if( $s =~ /^\+/ ){
		$subsection = 0;
		++$section;
		$s = sprintf("%d. %s",$section,$');
	    }
	    &puts("<h2>$s</h2>");
	}elsif( $fragment =~ /\A\s*\|\|/ ){
	    ### <TABLE> ###
	    my $table = &preprocess($');
	    my @table = split(/\|\|/,$table);
	    &puts("<table border>");
	    foreach my $tr (@table){
		&puts("<tr>\n");
		my @td=split(/\|/,$tr);
		foreach my $td (@td){
		    &puts( "<td>${td}</td>\n" );
		}
		&puts("</tr>\n");
	    }
	    &puts("</table>\n");
	}else{
	    my $s = &preprocess($fragment);
	    &puts("<p>${s}</p>\n\n");
	}
    }
}
