# Generated Code Do Not Modify
# package org.allbinary.graph
use v6.d;
need JR;
need java::lang::Object;
my $jci_E;
my $jsf_E__e = Any;

class org::allbinary::graph::E is java::lang::Object {

    submethod TWEAK() { $jci_E or org::allbinary::graph::E.jclinit; }

    method jclinit() {
        return if $jci_E;
        $jci_E = True;
        $jsf_E__e = JR.c('org::allbinary::graph::E').new.jinit_E_0();
    }
    method jsget_e() is rw { $jci_E or org::allbinary::graph::E.jclinit; $jsf_E__e }

    method initFields_E() {
        self;
    }

    method jinit_E_0() {
        self.jinit_Object_0();
        self.initFields_E();
        self;
    }
    method newInstance_0() {
        return $jsf_E__e;
    }
}


JR.register('org::allbinary::graph::E', org::allbinary::graph::E);

