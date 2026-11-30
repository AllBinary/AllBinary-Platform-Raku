# Generated Code Do Not Modify
# package org.allbinary.business.category.store.theme
use v6.d;
need JR;
need java::lang::Object;
need java::util::Comparator;
my $jci_ThemeComparator;

class org::allbinary::business::category::store::theme::ThemeComparator is java::lang::Object does java::util::Comparator {

    submethod TWEAK() { $jci_ThemeComparator or org::allbinary::business::category::store::theme::ThemeComparator.jclinit; }

    method jclinit() {
        return if $jci_ThemeComparator;
        $jci_ThemeComparator = True;
    }

    method initFields_ThemeComparator() {
        self;
    }
    method jinit_ThemeComparator_0() {
        self.jinit_Object_0();
        self.initFields_ThemeComparator();
        self;
    }
    method compare_2($anyType is copy, $object2 is copy) {
        my $string = $anyType;
        my $string2 = $object2;
        return $string.compareTo_1($string2);
    }
}


JR.register('org::allbinary::business::category::store::theme::ThemeComparator', org::allbinary::business::category::store::theme::ThemeComparator);

