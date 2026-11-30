# Generated Code Do Not Modify
# package org.allbinary.util
use v6.d;
need JR;
need java::lang::Object;
need java::util::HashMap;
my $jci_ABHashMap;

class org::allbinary::util::ABHashMap is java::util::HashMap {

    submethod TWEAK() { $jci_ABHashMap or org::allbinary::util::ABHashMap.jclinit; }

    method jclinit() {
        return if $jci_ABHashMap;
        $jci_ABHashMap = True;
        java::util::HashMap.jclinit;
    }

    method initFields_ABHashMap() {
        self;
    }

    method jinit_ABHashMap_0() {
        self.jinit_HashMap_0();
        self.initFields_ABHashMap();
        self;
    }
}


JR.register('org::allbinary::util::ABHashMap', org::allbinary::util::ABHashMap);

