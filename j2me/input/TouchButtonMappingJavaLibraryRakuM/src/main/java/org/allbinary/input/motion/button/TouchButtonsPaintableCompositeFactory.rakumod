# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
my $jci_TouchButtonsPaintableCompositeFactory;

class org::allbinary::input::motion::button::TouchButtonsPaintableCompositeFactory is java::lang::Object {

    submethod TWEAK() { $jci_TouchButtonsPaintableCompositeFactory or org::allbinary::input::motion::button::TouchButtonsPaintableCompositeFactory.jclinit; }

    method jclinit() {
        return if $jci_TouchButtonsPaintableCompositeFactory;
        $jci_TouchButtonsPaintableCompositeFactory = True;
    }

    method initFields_TouchButtonsPaintableCompositeFactory() {
        self;
    }

    method jinit_TouchButtonsPaintableCompositeFactory_0() {
        self.jinit_Object_0();
        self.initFields_TouchButtonsPaintableCompositeFactory();
        self;
    }
    method getInstance_2($inputMappingInterface is copy, $basicColor is copy) {
        $jci_TouchButtonsPaintableCompositeFactory or org::allbinary::input::motion::button::TouchButtonsPaintableCompositeFactory.jclinit;
        return JR.c('org::allbinary::input::motion::button::TouchButtonsPaintableComposite').new.jinit_TouchButtonsPaintableComposite_2($inputMappingInterface, $basicColor);
    }
}


JR.register('org::allbinary::input::motion::button::TouchButtonsPaintableCompositeFactory', org::allbinary::input::motion::button::TouchButtonsPaintableCompositeFactory);

