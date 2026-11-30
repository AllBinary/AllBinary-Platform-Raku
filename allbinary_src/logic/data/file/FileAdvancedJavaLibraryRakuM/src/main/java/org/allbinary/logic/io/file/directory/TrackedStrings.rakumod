# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.directory
use v6.d;
need JR;
need java::lang::Object;
my $jci_TrackedStrings;
my $jsf_TrackedStrings__instance = Any;

class org::allbinary::logic::io::file::directory::TrackedStrings is java::lang::Object {
    has $.jf_TARGET_PATH_WINDOWS is rw = Any;
    has $.jf_TARGET_PATH_UNIX is rw = Any;
    has $.jf_HTML_TEMP is rw = Any;
    has $.jf_APPLICATION is rw = Any;
    has $.jf_APP is rw = Any;
    has $.jf_GIT_COMMAND is rw = Any;
    has $.jf_CHANGE_DIRECTORY_OPTION is rw = Any;
    has $.jf_LIST_FILES_COMMAND is rw = Any;
    has $.jf_ERROR_UNMATCH_OPTION is rw = Any;
    has $.jf_PATHSPEC_SEPARATOR is rw = Any;
    has $.jf_SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE is rw = Any;

    submethod TWEAK() { $jci_TrackedStrings or org::allbinary::logic::io::file::directory::TrackedStrings.jclinit; }

    method jclinit() {
        return if $jci_TrackedStrings;
        $jci_TrackedStrings = True;
        $jsf_TrackedStrings__instance = JR.c('org::allbinary::logic::io::file::directory::TrackedStrings').new.jinit_TrackedStrings_0();
    }
    method jsget_instance() is rw { $jci_TrackedStrings or org::allbinary::logic::io::file::directory::TrackedStrings.jclinit; $jsf_TrackedStrings__instance }

    method initFields_TrackedStrings() {
        $!jf_TARGET_PATH_WINDOWS = "\\target\\";
        $!jf_TARGET_PATH_UNIX = '/target/';
        $!jf_HTML_TEMP = 'HTMLTemp';
        $!jf_APPLICATION = 'Application';
        $!jf_APP = "\\app";
        $!jf_GIT_COMMAND = 'git';
        $!jf_CHANGE_DIRECTORY_OPTION = '-C';
        $!jf_LIST_FILES_COMMAND = 'ls-files';
        $!jf_ERROR_UNMATCH_OPTION = '--error-unmatch';
        $!jf_PATHSPEC_SEPARATOR = '--';
        $!jf_SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE = '-z';
        self;
    }

    method jinit_TrackedStrings_0() {
        self.jinit_Object_0();
        self.initFields_TrackedStrings();
        self;
    }
    method getInstance_0() {
        $jci_TrackedStrings or org::allbinary::logic::io::file::directory::TrackedStrings.jclinit;
        return $jsf_TrackedStrings__instance;
    }
}


JR.register('org::allbinary::logic::io::file::directory::TrackedStrings', org::allbinary::logic::io::file::directory::TrackedStrings);

