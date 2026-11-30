# Generated Code Do Not Modify
# package org.allbinary
use v6.d;
need JR;
need java::lang::Object;
my $jci_AndroidUtil;

class org::allbinary::AndroidUtil is java::lang::Object {

    submethod TWEAK() { $jci_AndroidUtil or org::allbinary::AndroidUtil.jclinit; }

    method jclinit() {
        return if $jci_AndroidUtil;
        $jci_AndroidUtil = True;
    }

    method initFields_AndroidUtil() {
        self;
    }
    method jinit_AndroidUtil_0() {
        self.jinit_Object_0();
        self.initFields_AndroidUtil();
        self;
    }
    method isMemoryRestrictive_0() {
        $jci_AndroidUtil or org::allbinary::AndroidUtil.jclinit;
        return False;
    }
    method isAndroid_0() {
        $jci_AndroidUtil or org::allbinary::AndroidUtil.jclinit;
        return False;
    }
}


JR.register('org::allbinary::AndroidUtil', org::allbinary::AndroidUtil);

