# Generated Code Do Not Modify
# package org.allbinary.util
use v6.d;
need JR;
need java::lang::Object;
need java::util::Hashtable;
my $jci_ABHashtable;

class org::allbinary::util::ABHashtable is java::util::Hashtable {

    submethod TWEAK() { $jci_ABHashtable or org::allbinary::util::ABHashtable.jclinit; }

    method jclinit() {
        return if $jci_ABHashtable;
        $jci_ABHashtable = True;
        java::util::Hashtable.jclinit;
    }

    method initFields_ABHashtable() {
        self;
    }
    method jinit_ABHashtable_1($initialCapacity is copy) {
        self.jinit_Hashtable_1($initialCapacity);
        self.initFields_ABHashtable();
        self;
    }
    method jinit_ABHashtable_0() {
        self.jinit_Hashtable_0();
        self.initFields_ABHashtable();
        self;
    }
}


JR.register('org::allbinary::util::ABHashtable', org::allbinary::util::ABHashtable);

