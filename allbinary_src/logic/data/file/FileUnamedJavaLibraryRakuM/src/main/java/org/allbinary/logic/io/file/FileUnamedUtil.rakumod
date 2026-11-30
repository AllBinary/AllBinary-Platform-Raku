# Generated Code Do Not Modify
# package org.allbinary.logic.io.file
use v6.d;
need JR;
need java::lang::Object;
my $jci_FileUnamedUtil;
my $jsf_FileUnamedUtil__instance = Any;

class org::allbinary::logic::io::file::FileUnamedUtil is java::lang::Object {
    has $.jf_commonSeps is rw = Any;

    submethod TWEAK() { $jci_FileUnamedUtil or org::allbinary::logic::io::file::FileUnamedUtil.jclinit; }

    method jclinit() {
        return if $jci_FileUnamedUtil;
        $jci_FileUnamedUtil = True;
        $jsf_FileUnamedUtil__instance = JR.c('org::allbinary::logic::io::file::FileUnamedUtil').new.jinit_FileUnamedUtil_0();
    }
    method jsget_instance() is rw { $jci_FileUnamedUtil or org::allbinary::logic::io::file::FileUnamedUtil.jclinit; $jsf_FileUnamedUtil__instance }

    method initFields_FileUnamedUtil() {
        $!jf_commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        self;
    }

    method jinit_FileUnamedUtil_0() {
        self.jinit_Object_0();
        self.initFields_FileUnamedUtil();
        self;
    }
    method getInstance_0() {
        $jci_FileUnamedUtil or org::allbinary::logic::io::file::FileUnamedUtil.jclinit;
        return $jsf_FileUnamedUtil__instance;
    }
    method process_1($string is copy) {
        my $simplifiedString = $string.toLowerCase_0();
        $simplifiedString = $simplifiedString.replace_2($!jf_commonSeps.jf_SPACE, $!jf_commonSeps.jf_UNDERSCORE);
        $simplifiedString = $simplifiedString.replace_2($!jf_commonSeps.jf_DASH, $!jf_commonSeps.jf_UNDERSCORE);
        return $simplifiedString;
    }
}


JR.register('org::allbinary::logic::io::file::FileUnamedUtil', org::allbinary::logic::io::file::FileUnamedUtil);

