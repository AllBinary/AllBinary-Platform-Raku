# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.constraints
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::module::ImageComparatorConstraints;
my $jci_NoImageComparatorConstraints;

class org::allbinary::input::automation::module::generic::constraints::NoImageComparatorConstraints is org::allbinary::input::automation::module::ImageComparatorConstraints {

    submethod TWEAK() { $jci_NoImageComparatorConstraints or org::allbinary::input::automation::module::generic::constraints::NoImageComparatorConstraints.jclinit; }

    method jclinit() {
        return if $jci_NoImageComparatorConstraints;
        $jci_NoImageComparatorConstraints = True;
        org::allbinary::input::automation::module::ImageComparatorConstraints.jclinit;
    }

    method initFields_NoImageComparatorConstraints() {
        self;
    }
    method jinit_NoImageComparatorConstraints_0() {
        self.jinit_ImageComparatorConstraints_1(1);
        self.initFields_NoImageComparatorConstraints();
        self.setMaxNonMatchingPixelDeltas_1(JR.c('java::lang::Integer').jsget_MAX_VALUE);
        self;
    }
    method isColorAllowed_3($frame is copy, $point is copy, $color is copy) {
        return True;
    }
    method isImageValid_1($bufferedImage is copy) {
        return True;
    }
}


JR.register('org::allbinary::input::automation::module::generic::constraints::NoImageComparatorConstraints', org::allbinary::input::automation::module::generic::constraints::NoImageComparatorConstraints);

