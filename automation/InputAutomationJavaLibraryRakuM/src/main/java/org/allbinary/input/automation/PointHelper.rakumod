# Generated Code Do Not Modify
# package org.allbinary.input.automation
use v6.d;
need JR;
need java::lang::Object;
my $jci_PointHelper;
my $jsf_PointHelper__two = 2.0e0;

class org::allbinary::input::automation::PointHelper is java::lang::Object {

    submethod TWEAK() { $jci_PointHelper or org::allbinary::input::automation::PointHelper.jclinit; }

    method jclinit() {
        return if $jci_PointHelper;
        $jci_PointHelper = True;
    }
    method jsget_two() is rw { $jci_PointHelper or org::allbinary::input::automation::PointHelper.jclinit; $jsf_PointHelper__two }

    method initFields_PointHelper() {
        self;
    }
    method jinit_PointHelper_0() {
        self.jinit_Object_0();
        self.initFields_PointHelper();
        self;
    }
    method getCenterPoint_1($rectangle is copy) {
        $jci_PointHelper or org::allbinary::input::automation::PointHelper.jclinit;
        my $x = (JR.d($rectangle.getX_0()) + JR.ddiv(JR.d($rectangle.getWidth_0()), $jsf_PointHelper__two));
        my $y = (JR.d($rectangle.getY_0()) + JR.ddiv(JR.d($rectangle.getHeight_0()), $jsf_PointHelper__two));
        return JR.c('org::allbinary::input::automation::PointFactory').getInstance_2(JR.d2i($x), JR.d2i($y));
    }
}


JR.register('org::allbinary::input::automation::PointHelper', org::allbinary::input::automation::PointHelper);

