# Generated Code Do Not Modify
# package org.allbinary.util
use v6.d;
need JR;
need java::lang::Object;
my $jci_ABCharacter;

class org::allbinary::util::ABCharacter is java::lang::Object {

    submethod TWEAK() { $jci_ABCharacter or org::allbinary::util::ABCharacter.jclinit; }

    method jclinit() {
        return if $jci_ABCharacter;
        $jci_ABCharacter = True;
    }

    method initFields_ABCharacter() {
        self;
    }

    method jinit_ABCharacter_0() {
        self.jinit_Object_0();
        self.initFields_ABCharacter();
        self;
    }
    method toString_1($ch is copy) {
        $jci_ABCharacter or org::allbinary::util::ABCharacter.jclinit;
        return JR.c('java::lang::Character').toString_1($ch);
    }
}


JR.register('org::allbinary::util::ABCharacter', org::allbinary::util::ABCharacter);

