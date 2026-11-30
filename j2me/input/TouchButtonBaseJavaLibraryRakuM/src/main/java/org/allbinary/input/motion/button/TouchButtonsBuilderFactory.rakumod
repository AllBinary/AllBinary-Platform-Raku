# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
my $jci_TouchButtonsBuilderFactory;
my $jsf_TouchButtonsBuilderFactory__NO_TOUCH_BUTTON_BUILDER_FACTORY = Any;

class org::allbinary::input::motion::button::TouchButtonsBuilderFactory is java::lang::Object {

    submethod TWEAK() { $jci_TouchButtonsBuilderFactory or org::allbinary::input::motion::button::TouchButtonsBuilderFactory.jclinit; }

    method jclinit() {
        return if $jci_TouchButtonsBuilderFactory;
        $jci_TouchButtonsBuilderFactory = True;
        $jsf_TouchButtonsBuilderFactory__NO_TOUCH_BUTTON_BUILDER_FACTORY = JR.c('org::allbinary::input::motion::button::TouchButtonsBuilderFactory').new.jinit_TouchButtonsBuilderFactory_0();
    }
    method jsget_NO_TOUCH_BUTTON_BUILDER_FACTORY() is rw { $jci_TouchButtonsBuilderFactory or org::allbinary::input::motion::button::TouchButtonsBuilderFactory.jclinit; $jsf_TouchButtonsBuilderFactory__NO_TOUCH_BUTTON_BUILDER_FACTORY }

    method initFields_TouchButtonsBuilderFactory() {
        self;
    }

    method jinit_TouchButtonsBuilderFactory_0() {
        self.jinit_Object_0();
        self.initFields_TouchButtonsBuilderFactory();
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::input::motion::button::NoButtonsTouchInputFactory').getInstance_0();
    }
}


JR.register('org::allbinary::input::motion::button::TouchButtonsBuilderFactory', org::allbinary::input::motion::button::TouchButtonsBuilderFactory);

