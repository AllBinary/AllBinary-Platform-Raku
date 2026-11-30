# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
my $jci_NoButtonsTouchInputFactory;
my $jsf_NoButtonsTouchInputFactory__instance = Any;

class org::allbinary::input::motion::button::NoButtonsTouchInputFactory is java::lang::Object {

    submethod TWEAK() { $jci_NoButtonsTouchInputFactory or org::allbinary::input::motion::button::NoButtonsTouchInputFactory.jclinit; }

    method jclinit() {
        return if $jci_NoButtonsTouchInputFactory;
        $jci_NoButtonsTouchInputFactory = True;
        $jsf_NoButtonsTouchInputFactory__instance = JR.c('org::allbinary::input::motion::button::BaseTouchInput').new.jinit_BaseTouchInput_0();
    }
    method jsget_instance() is rw { $jci_NoButtonsTouchInputFactory or org::allbinary::input::motion::button::NoButtonsTouchInputFactory.jclinit; $jsf_NoButtonsTouchInputFactory__instance }

    method initFields_NoButtonsTouchInputFactory() {
        self;
    }

    method jinit_NoButtonsTouchInputFactory_0() {
        self.jinit_Object_0();
        self.initFields_NoButtonsTouchInputFactory();
        self;
    }
    method getInstance_0() {
        $jci_NoButtonsTouchInputFactory or org::allbinary::input::motion::button::NoButtonsTouchInputFactory.jclinit;
        return $jsf_NoButtonsTouchInputFactory__instance;
    }
}


JR.register('org::allbinary::input::motion::button::NoButtonsTouchInputFactory', org::allbinary::input::motion::button::NoButtonsTouchInputFactory);

