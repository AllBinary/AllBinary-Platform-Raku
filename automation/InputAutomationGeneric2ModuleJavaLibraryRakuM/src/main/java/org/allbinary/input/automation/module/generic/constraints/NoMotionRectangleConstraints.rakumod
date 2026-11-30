# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.constraints
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::module::MotionRectangleConstraints;
my $jci_NoMotionRectangleConstraints;

class org::allbinary::input::automation::module::generic::constraints::NoMotionRectangleConstraints is org::allbinary::input::automation::module::MotionRectangleConstraints {

    submethod TWEAK() { $jci_NoMotionRectangleConstraints or org::allbinary::input::automation::module::generic::constraints::NoMotionRectangleConstraints.jclinit; }

    method jclinit() {
        return if $jci_NoMotionRectangleConstraints;
        $jci_NoMotionRectangleConstraints = True;
        org::allbinary::input::automation::module::MotionRectangleConstraints.jclinit;
    }

    method initFields_NoMotionRectangleConstraints() {
        self;
    }
    method jinit_NoMotionRectangleConstraints_0() {
        self.jinit_MotionRectangleConstraints_0();
        self.initFields_NoMotionRectangleConstraints();
        self.setMinDimension_1(JR.c('org::allbinary::input::automation::module::generic::constraints::Dimension').new.jinit_Dimension_2(0, 0));
        self.setMinArea_1(0);
        self.setMaxDimension_1(JR.c('org::allbinary::input::automation::module::generic::constraints::Dimension').new.jinit_Dimension_2(JR.c('java::lang::Integer').jsget_MAX_VALUE, JR.c('java::lang::Integer').jsget_MAX_VALUE));
        self.setMaxMotionRectangles_1(JR.c('java::lang::Integer').jsget_MAX_VALUE);
        self;
    }
    method isValid_3($frame is copy, $bufferedImage is copy, $rectangle is copy) {
        return True;
    }
}


JR.register('org::allbinary::input::automation::module::generic::constraints::NoMotionRectangleConstraints', org::allbinary::input::automation::module::generic::constraints::NoMotionRectangleConstraints);

