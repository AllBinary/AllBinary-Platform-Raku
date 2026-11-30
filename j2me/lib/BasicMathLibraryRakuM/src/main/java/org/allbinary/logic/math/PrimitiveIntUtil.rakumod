# Generated Code Do Not Modify
# package org.allbinary.logic.math
use v6.d;
need JR;
need java::lang::Object;
my $jci_PrimitiveIntUtil;

class org::allbinary::logic::math::PrimitiveIntUtil is java::lang::Object {

    submethod TWEAK() { $jci_PrimitiveIntUtil or org::allbinary::logic::math::PrimitiveIntUtil.jclinit; }

    method jclinit() {
        return if $jci_PrimitiveIntUtil;
        $jci_PrimitiveIntUtil = True;
    }

    method initFields_PrimitiveIntUtil() {
        self;
    }
    method jinit_PrimitiveIntUtil_0() {
        self.jinit_Object_0();
        self.initFields_PrimitiveIntUtil();
        self;
    }
    method getArrayInstance_0() {
        $jci_PrimitiveIntUtil or org::allbinary::logic::math::PrimitiveIntUtil.jclinit;
        return JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_INT_ARRAY;
    }
    method getTwoDimensionalArrayInstance_0() {
        $jci_PrimitiveIntUtil or org::allbinary::logic::math::PrimitiveIntUtil.jclinit;
        return JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_INT_ARRAY_ARRAY;
    }
}


JR.register('org::allbinary::logic::math::PrimitiveIntUtil', org::allbinary::logic::math::PrimitiveIntUtil);

