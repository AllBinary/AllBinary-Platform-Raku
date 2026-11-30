# Generated Code Do Not Modify
# package org.allbinary.logic.java.character
use v6.d;
need JR;
need java::lang::Object;
my $jci_CharacterSet;

class org::allbinary::logic::java::character::CharacterSet is java::lang::Object {

    submethod TWEAK() { $jci_CharacterSet or org::allbinary::logic::java::character::CharacterSet.jclinit; }

    method jclinit() {
        return if $jci_CharacterSet;
        $jci_CharacterSet = True;
    }

    method initFields_CharacterSet() {
        self;
    }
    method jinit_CharacterSet_0() {
        self.jinit_Object_0();
        self.initFields_CharacterSet();
        self;
    }
    method toString_0() {
        return 'Default Character Set: Empty Implementation';
    }
}


JR.register('org::allbinary::logic::java::character::CharacterSet', org::allbinary::logic::java::character::CharacterSet);

