# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
my $jci_TouchButtonsPaintableFactory;

class org::allbinary::input::motion::button::TouchButtonsPaintableFactory is java::lang::Object {

    submethod TWEAK() { $jci_TouchButtonsPaintableFactory or org::allbinary::input::motion::button::TouchButtonsPaintableFactory.jclinit; }

    method jclinit() {
        return if $jci_TouchButtonsPaintableFactory;
        $jci_TouchButtonsPaintableFactory = True;
    }

    method initFields_TouchButtonsPaintableFactory() {
        self;
    }

    method jinit_TouchButtonsPaintableFactory_0() {
        self.jinit_Object_0();
        self.initFields_TouchButtonsPaintableFactory();
        self;
    }
    method getInstance_1($basicColor is copy) {
        $jci_TouchButtonsPaintableFactory or org::allbinary::input::motion::button::TouchButtonsPaintableFactory.jclinit;
        return JR.c('org::allbinary::input::motion::button::TouchButtonsPaintable').new.jinit_TouchButtonsPaintable_1($basicColor);
    }
}


JR.register('org::allbinary::input::motion::button::TouchButtonsPaintableFactory', org::allbinary::input::motion::button::TouchButtonsPaintableFactory);

