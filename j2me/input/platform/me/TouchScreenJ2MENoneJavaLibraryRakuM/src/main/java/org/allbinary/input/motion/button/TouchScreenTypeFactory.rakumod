# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
my $jci_TouchScreenTypeFactory;
my $jsf_TouchScreenTypeFactory__instance = Any;

class org::allbinary::input::motion::button::TouchScreenTypeFactory is java::lang::Object {

    submethod TWEAK() { $jci_TouchScreenTypeFactory or org::allbinary::input::motion::button::TouchScreenTypeFactory.jclinit; }

    method jclinit() {
        return if $jci_TouchScreenTypeFactory;
        $jci_TouchScreenTypeFactory = True;
        $jsf_TouchScreenTypeFactory__instance = JR.c('org::allbinary::input::motion::button::TouchScreenTypeFactory').new.jinit_TouchScreenTypeFactory_0();
    }
    method jsget_instance() is rw { $jci_TouchScreenTypeFactory or org::allbinary::input::motion::button::TouchScreenTypeFactory.jclinit; $jsf_TouchScreenTypeFactory__instance }

    method initFields_TouchScreenTypeFactory() {
        self;
    }
    method getInstance_0() {
        $jci_TouchScreenTypeFactory or org::allbinary::input::motion::button::TouchScreenTypeFactory.jclinit;
        return $jsf_TouchScreenTypeFactory__instance;
    }
    method jinit_TouchScreenTypeFactory_0() {
        self.jinit_Object_0();
        self.initFields_TouchScreenTypeFactory();
        my $touchScreenFactory = JR.c('org::allbinary::input::motion::button::TouchScreenFactory').getInstance_0();
        $touchScreenFactory.setTouch_1(False);
        self;
    }
}


JR.register('org::allbinary::input::motion::button::TouchScreenTypeFactory', org::allbinary::input::motion::button::TouchScreenTypeFactory);

