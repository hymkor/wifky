ifeq ($(OS),Windows_NT)
    SHELL=CMD.EXE
    SET=set
    NUL=nul
    CP=copy
    MV=move
else
    SET=export
    NUL=/dev/null
    CP=cp
    MV=mv
endif

usage:
	@echo $(MAKE) dist, doc or docs

VERSION:=$(shell git describe --tags 2>$(NUL) || echo v0.0.0)
NAME=$(notdir $(CURDIR))

dist:
	$(CP) wifky.pl wifky_usrbin.pl
	gawk "{ gsub(/#!\/usr\/bin\/perl/,\"#!/usr/local/bin/perl\") ; print }" wifky.pl > wifky_local.pl
	zip -m $(NAME)-$(VERSION).zip wifky_local.pl wifky_usrbin.pl

release:
	$(GO) run github.com/hymkor/latest-notes@latest | gh release create -d --notes-file - -t $(VERSION) $(VERSION) $(wildcard $(NAME)-$(VERSION).zip)

ifndef DATDIR
DATDIR?=../wifky.sakura.ne.jp/index.dat
endif
MDDIR=$(CURDIR)/doc
HTMLDIR=$(CURDIR)/docs
NEWDIR=$(CURDIR)/newdoc

doc:
	wifky2fs -nglist "$(CURDIR)/nglist.txt" -menubar "[FrontPage](README.md) [Index](IndexPage.md) [Recent](RecentPage.md) [RSS](rss.xml)" -utc -eucjp $(DATDIR) $(MDDIR)
	joinarticles $(MDDIR)/(2*.md $(MDDIR)/FrontPage.md > $(MDDIR)/README.md
	indexpage -utc $(MDDIR) > $(MDDIR)/IndexPage.md
	indexpage -utc -r $(MDDIR) > $(MDDIR)/RecentPage.md

docs:
	for %%I in ($(MDDIR)\*.md) do minipage -o "$(HTMLDIR)\%%~nI.html" -mtime-from "%%~I" -title "A single file wiki wifky - %%~nI" -rss "rss.xml" -css "default.css" -readme-to-index -sidebar $(NEWDIR)\Sidebar.md $(MDDIR)\Header.md $(NEWDIR)/caution.md "%%~I"
	pushd "$(HTMLDIR)" && $(MV) "README.html" "index.html" && popd
	pushd "$(HTMLDIR)" && file2feed -o rss.xml https://hymkor.github.io/wifky index.html "(20*.html" && popd

files:
	for /D %%I in ($(MDDIR)\*.files) do robocopy "%%~I" "$(HTMLDIR)\%%~nI.files" /E

newdoc:
	pushd doc && update-recents ../newdoc/Sidebar.md | sponge ../newdoc/Sidebar.md && popd

.PHONY: dist doc docs newdoc release files
