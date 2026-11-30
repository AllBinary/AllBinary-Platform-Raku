# Generated Code Do Not Modify
# package org.allbinary.logic.control.sort
use v6.d;
need JR;
need java::lang::Object;
need java::util::Comparator;
my $jci_StringComparator;

class org::allbinary::logic::control::sort::StringComparator is java::lang::Object does java::util::Comparator {

    submethod TWEAK() { $jci_StringComparator or org::allbinary::logic::control::sort::StringComparator.jclinit; }

    method jclinit() {
        return if $jci_StringComparator;
        $jci_StringComparator = True;
    }

    method initFields_StringComparator() {
        self;
    }
    method jinit_StringComparator_0() {
        self.jinit_Object_0();
        self.initFields_StringComparator();
        self;
    }
    method compare_2($anyType is copy, $object2 is copy) {
        my $string = $anyType;
        my $string2 = $object2;
        return $string.compareTo_1($string2);
    }
}


JR.register('org::allbinary::logic::control::sort::StringComparator', org::allbinary::logic::control::sort::StringComparator);

