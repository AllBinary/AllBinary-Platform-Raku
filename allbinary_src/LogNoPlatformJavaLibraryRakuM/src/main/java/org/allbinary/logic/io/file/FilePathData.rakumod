# Generated Code Do Not Modify
# package org.allbinary.logic.io.file
use v6.d;
need JR;
need java::lang::Object;
my $jci_FilePathData;
my $jsf_FilePathData__instance = Any;

class org::allbinary::logic::io::file::FilePathData is java::lang::Object {
    has $.jf_SEPARATORCHAR is rw = 0;
    has $.jf_PATH_START is rw = Any;

    submethod TWEAK() { $jci_FilePathData or org::allbinary::logic::io::file::FilePathData.jclinit; }

    method jclinit() {
        return if $jci_FilePathData;
        $jci_FilePathData = True;
        $jsf_FilePathData__instance = JR.c('org::allbinary::logic::io::file::FilePathData').new.jinit_FilePathData_0();
    }
    method jsget_instance() is rw { $jci_FilePathData or org::allbinary::logic::io::file::FilePathData.jclinit; $jsf_FilePathData__instance }

    method initFields_FilePathData() {
        $!jf_SEPARATORCHAR = JR.c('java::io::File').jsget_separatorChar;
        $!jf_PATH_START = JR.c('java::io::File').jsget_separator;
        self;
    }
    method getInstance_0() {
        $jci_FilePathData or org::allbinary::logic::io::file::FilePathData.jclinit;
        return $jsf_FilePathData__instance;
    }
    method jinit_FilePathData_0() {
        self.jinit_Object_0();
        self.initFields_FilePathData();
        if ((JR.same(JR.c('java::io::File').jsget_separatorChar, 92))) {
            $!jf_PATH_START = (JR.s(JR.c('java::io::File').jsget_separator) ~ JR.s(JR.c('java::io::File').jsget_separator));
        }
        self;
    }
}


JR.register('org::allbinary::logic::io::file::FilePathData', org::allbinary::logic::io::file::FilePathData);

