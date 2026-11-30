# Generated Code Do Not Modify
# package org.allbinary.logic.math
use v6.d;
need JR;
need java::lang::Object;
my $jci_PrimitiveFloatUtil;

class org::allbinary::logic::math::PrimitiveFloatUtil is java::lang::Object {

    submethod TWEAK() { $jci_PrimitiveFloatUtil or org::allbinary::logic::math::PrimitiveFloatUtil.jclinit; }

    method jclinit() {
        return if $jci_PrimitiveFloatUtil;
        $jci_PrimitiveFloatUtil = True;
    }

    method initFields_PrimitiveFloatUtil() {
        self;
    }
    method jinit_PrimitiveFloatUtil_0() {
        self.jinit_Object_0();
        self.initFields_PrimitiveFloatUtil();
        self;
    }
    method getArrayInstance_0() {
        $jci_PrimitiveFloatUtil or org::allbinary::logic::math::PrimitiveFloatUtil.jclinit;
        return JR.newArray(0, 0e0);
    }
}


JR.register('org::allbinary::logic::math::PrimitiveFloatUtil', org::allbinary::logic::math::PrimitiveFloatUtil);

