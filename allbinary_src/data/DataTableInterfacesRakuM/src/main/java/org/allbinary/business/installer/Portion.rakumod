# Generated Code Do Not Modify
# package org.allbinary.business.installer
use v6.d;
need JR;
need java::lang::Object;
my $jci_Portion;

class org::allbinary::business::installer::Portion is java::lang::Object {
    has $.jf_current is rw = Any;
    has $.jf_total is rw = Any;

    submethod TWEAK() { $jci_Portion or org::allbinary::business::installer::Portion.jclinit; }

    method jclinit() {
        return if $jci_Portion;
        $jci_Portion = True;
    }

    method initFields_Portion() {
        self;
    }
    method jinit_Portion_1($hashMap is copy) {
        self.jinit_Object_0();
        self.initFields_Portion();
        $!jf_current = $hashMap.get_1('current');
        $!jf_total = $hashMap.get_1('total');
        self;
    }
    method getCurrent_0() {
        return $!jf_current;
    }
    method getTotal_0() {
        return $!jf_total;
    }
}


JR.register('org::allbinary::business::installer::Portion', org::allbinary::business::installer::Portion);

