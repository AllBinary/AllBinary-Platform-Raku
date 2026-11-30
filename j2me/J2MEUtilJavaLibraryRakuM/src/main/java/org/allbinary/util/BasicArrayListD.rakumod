# Generated Code Do Not Modify
# package org.allbinary.util
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::util::BasicArrayListS;
my $jci_BasicArrayListD;

class org::allbinary::util::BasicArrayListD is org::allbinary::util::BasicArrayListS {

    submethod TWEAK() { $jci_BasicArrayListD or org::allbinary::util::BasicArrayListD.jclinit; }

    method jclinit() {
        return if $jci_BasicArrayListD;
        $jci_BasicArrayListD = True;
        org::allbinary::util::BasicArrayListS.jclinit;
    }

    method initFields_BasicArrayListD() {
        self;
    }
    method jinit_BasicArrayListD_0() {
        self.jinit_BasicArrayListS_1(7);
        self.initFields_BasicArrayListD();
        self;
    }
}


JR.register('org::allbinary::util::BasicArrayListD', org::allbinary::util::BasicArrayListD);

