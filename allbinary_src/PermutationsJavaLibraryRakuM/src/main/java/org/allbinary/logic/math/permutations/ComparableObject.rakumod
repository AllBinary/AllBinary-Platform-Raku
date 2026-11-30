# Generated Code Do Not Modify
# package org.allbinary.logic.math.permutations
use v6.d;
need JR;
need java::lang::Object;
need java::lang::Comparable;
my $jci_ComparableObject;

class org::allbinary::logic::math::permutations::ComparableObject is java::lang::Object does java::lang::Comparable {

    submethod TWEAK() { $jci_ComparableObject or org::allbinary::logic::math::permutations::ComparableObject.jclinit; }

    method jclinit() {
        return if $jci_ComparableObject;
        $jci_ComparableObject = True;
    }

    method initFields_ComparableObject() {
        self;
    }

    method jinit_ComparableObject_0() {
        self.jinit_Object_0();
        self.initFields_ComparableObject();
        self;
    }
    method compareTo_1($anyType is copy) {
        if ((JR.c('org::allbinary::TsUtil').getInstance_0().hashCode_1(self) < JR.c('org::allbinary::TsUtil').getInstance_0().hashCode_1($anyType))) {
            return JR.i32(-1);
        } elsif ((JR.c('org::allbinary::TsUtil').getInstance_0().hashCode_1(self) > JR.c('org::allbinary::TsUtil').getInstance_0().hashCode_1($anyType))) {
            return 1;
        }
        return 0;
    }
}


JR.register('org::allbinary::logic::math::permutations::ComparableObject', org::allbinary::logic::math::permutations::ComparableObject);

