# Generated Code Do Not Modify
# package org.allbinary
use v6.d;
need JR;
need java::lang::Object;
my $jci_AvianUtil;

class org::allbinary::AvianUtil is java::lang::Object {

    submethod TWEAK() { $jci_AvianUtil or org::allbinary::AvianUtil.jclinit; }

    method jclinit() {
        return if $jci_AvianUtil;
        $jci_AvianUtil = True;
    }

    method initFields_AvianUtil() {
        self;
    }

    method jinit_AvianUtil_0() {
        self.jinit_Object_0();
        self.initFields_AvianUtil();
        self;
    }
    method isAvian_0() {
        $jci_AvianUtil or org::allbinary::AvianUtil.jclinit;
        return False;
    }
}


JR.register('org::allbinary::AvianUtil', org::allbinary::AvianUtil);

