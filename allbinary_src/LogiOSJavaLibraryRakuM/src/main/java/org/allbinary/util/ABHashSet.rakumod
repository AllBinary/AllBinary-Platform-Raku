# Generated Code Do Not Modify
# package org.allbinary.util
use v6.d;
need JR;
need java::lang::Object;
need java::util::HashSet;
my $jci_ABHashSet;

class org::allbinary::util::ABHashSet is java::util::HashSet {

    submethod TWEAK() { $jci_ABHashSet or org::allbinary::util::ABHashSet.jclinit; }

    method jclinit() {
        return if $jci_ABHashSet;
        $jci_ABHashSet = True;
        java::util::HashSet.jclinit;
    }

    method initFields_ABHashSet() {
        self;
    }

    method jinit_ABHashSet_0() {
        self.jinit_HashSet_0();
        self.initFields_ABHashSet();
        self;
    }
}


JR.register('org::allbinary::util::ABHashSet', org::allbinary::util::ABHashSet);

