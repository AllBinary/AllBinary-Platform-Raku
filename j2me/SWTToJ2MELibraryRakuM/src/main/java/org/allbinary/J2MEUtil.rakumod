# Generated Code Do Not Modify
# package org.allbinary
use v6.d;
need JR;
need java::lang::Object;
my $jci_J2MEUtil;

class org::allbinary::J2MEUtil is java::lang::Object {

    submethod TWEAK() { $jci_J2MEUtil or org::allbinary::J2MEUtil.jclinit; }

    method jclinit() {
        return if $jci_J2MEUtil;
        $jci_J2MEUtil = True;
    }

    method initFields_J2MEUtil() {
        self;
    }
    method jinit_J2MEUtil_0() {
        self.jinit_Object_0();
        self.initFields_J2MEUtil();
        self;
    }
    method isJ2ME_0() {
        $jci_J2MEUtil or org::allbinary::J2MEUtil.jclinit;
        return False;
    }
    method isJ2SE_0() {
        $jci_J2MEUtil or org::allbinary::J2MEUtil.jclinit;
        return False;
    }
    method isHTML_0() {
        $jci_J2MEUtil or org::allbinary::J2MEUtil.jclinit;
        return False;
    }
}


JR.register('org::allbinary::J2MEUtil', org::allbinary::J2MEUtil);

