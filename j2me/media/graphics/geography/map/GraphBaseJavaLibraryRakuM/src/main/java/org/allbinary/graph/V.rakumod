# Generated Code Do Not Modify
# package org.allbinary.graph
use v6.d;
need JR;
need java::lang::Object;
my $jci_V;

class org::allbinary::graph::V is java::lang::Object {

    submethod TWEAK() { $jci_V or org::allbinary::graph::V.jclinit; }

    method jclinit() {
        return if $jci_V;
        $jci_V = True;
    }

    method initFields_V() {
        self;
    }

    method jinit_V_0() {
        self.jinit_Object_0();
        self.initFields_V();
        self;
    }
    method getId_0() {
        return 0;
    }
}


JR.register('org::allbinary::graph::V', org::allbinary::graph::V);

