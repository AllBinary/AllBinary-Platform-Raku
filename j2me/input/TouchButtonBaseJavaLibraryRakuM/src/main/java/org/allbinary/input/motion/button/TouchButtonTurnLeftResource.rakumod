# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::button::TouchButtonResource;
my $jci_TouchButtonTurnLeftResource;
my $jsf_TouchButtonTurnLeftResource__instance = Any;

class org::allbinary::input::motion::button::TouchButtonTurnLeftResource is org::allbinary::input::motion::button::TouchButtonResource {

    submethod TWEAK() { $jci_TouchButtonTurnLeftResource or org::allbinary::input::motion::button::TouchButtonTurnLeftResource.jclinit; }

    method jclinit() {
        return if $jci_TouchButtonTurnLeftResource;
        $jci_TouchButtonTurnLeftResource = True;
        org::allbinary::input::motion::button::TouchButtonResource.jclinit;
        $jsf_TouchButtonTurnLeftResource__instance = JR.c('org::allbinary::input::motion::button::TouchButtonTurnLeftResource').new.jinit_TouchButtonTurnLeftResource_0();
    }
    method jsget_instance() is rw { $jci_TouchButtonTurnLeftResource or org::allbinary::input::motion::button::TouchButtonTurnLeftResource.jclinit; $jsf_TouchButtonTurnLeftResource__instance }

    method initFields_TouchButtonTurnLeftResource() {
        self;
    }
    method getInstance_0() {
        $jci_TouchButtonTurnLeftResource or org::allbinary::input::motion::button::TouchButtonTurnLeftResource.jclinit;
        return $jsf_TouchButtonTurnLeftResource__instance;
    }
    method jinit_TouchButtonTurnLeftResource_0() {
        self.jinit_TouchButtonResource_2('/touch_button_turn_left_arrow_64_by_64.png', '/touch_button_turn_left_arrow_hint_64_by_64.png');
        self.initFields_TouchButtonTurnLeftResource();
        self;
    }
}


JR.register('org::allbinary::input::motion::button::TouchButtonTurnLeftResource', org::allbinary::input::motion::button::TouchButtonTurnLeftResource);

