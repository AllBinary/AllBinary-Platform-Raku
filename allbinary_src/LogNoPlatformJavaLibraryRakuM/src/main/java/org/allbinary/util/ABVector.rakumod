# Generated Code Do Not Modify
# package org.allbinary.util
use v6.d;
need JR;
need java::lang::Object;
need java::util::Vector;
my $jci_ABVector;

class org::allbinary::util::ABVector is java::util::Vector {

    submethod TWEAK() { $jci_ABVector or org::allbinary::util::ABVector.jclinit; }

    method jclinit() {
        return if $jci_ABVector;
        $jci_ABVector = True;
        java::util::Vector.jclinit;
    }

    method initFields_ABVector() {
        self;
    }

    method jinit_ABVector_0() {
        self.jinit_Vector_0();
        self.initFields_ABVector();
        self;
    }
}


JR.register('org::allbinary::util::ABVector', org::allbinary::util::ABVector);

