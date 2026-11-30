# Generated Code Do Not Modify
# package org.allbinary.logic.io.file
use v6.d;
need JR;
need java::lang::Object;
my $jci_FileData;
my $jsf_FileData__instance = Any;

class org::allbinary::logic::io::file::FileData is java::lang::Object {
    has $.jf_NAME is rw = Any;
    has $.jf_ISFILE is rw = Any;
    has $.jf_ISDIRECTORY is rw = Any;
    has $.jf_ISHIDDEN is rw = Any;
    has $.jf_ISABSOLUTE is rw = Any;
    has $.jf_ROOT_NAME is rw = Any;
    has $.jf_PATH is rw = Any;
    has $.jf_ABSOLUTE_PATH is rw = Any;
    has $.jf_CANONICAL_PATH is rw = Any;
    has $.jf_PARENT is rw = Any;
    has $.jf_MINLEN is rw = 0;
    has $.jf_MAXLEN is rw = 0;
    has $.jf_MAXIMAGEFILESIZE is rw = 0;
    has $.jf_MINIMAGEFILESIZE is rw = 0;
    has $.jf_MAXDOWNLOADABLEFILESIZE is rw = 0;
    has $.jf_MINDOWNLOADABLEFILESIZE is rw = 0;

    submethod TWEAK() { $jci_FileData or org::allbinary::logic::io::file::FileData.jclinit; }

    method jclinit() {
        return if $jci_FileData;
        $jci_FileData = True;
        $jsf_FileData__instance = JR.c('org::allbinary::logic::io::file::FileData').new.jinit_FileData_0();
    }
    method jsget_instance() is rw { $jci_FileData or org::allbinary::logic::io::file::FileData.jclinit; $jsf_FileData__instance }

    method initFields_FileData() {
        $!jf_NAME = 'FILE_NAME';
        $!jf_ISFILE = 'FILE_ISFILE';
        $!jf_ISDIRECTORY = 'FILE_ISDIRECTORY';
        $!jf_ISHIDDEN = 'FILE_ISHIDDEN';
        $!jf_ISABSOLUTE = 'FILE_ISABSOLUTE';
        $!jf_ROOT_NAME = 'FILE_ROOT_NAME';
        $!jf_PATH = 'FILE_PATH';
        $!jf_ABSOLUTE_PATH = 'FILE_ABSOLUTE_PATH';
        $!jf_CANONICAL_PATH = 'FILE_CANONICAL_PATH';
        $!jf_PARENT = 'FILE_PARENT';
        $!jf_MINLEN = 1;
        $!jf_MAXLEN = 120;
        $!jf_MAXIMAGEFILESIZE = 1048576;
        $!jf_MINIMAGEFILESIZE = 32;
        $!jf_MAXDOWNLOADABLEFILESIZE = JR.i32(1048576 * 20);
        $!jf_MINDOWNLOADABLEFILESIZE = 1;
        self;
    }
    method getInstance_0() {
        $jci_FileData or org::allbinary::logic::io::file::FileData.jclinit;
        return $jsf_FileData__instance;
    }
    method jinit_FileData_0() {
        self.jinit_Object_0();
        self.initFields_FileData();
        self;
    }
}


JR.register('org::allbinary::logic::io::file::FileData', org::allbinary::logic::io::file::FileData);

