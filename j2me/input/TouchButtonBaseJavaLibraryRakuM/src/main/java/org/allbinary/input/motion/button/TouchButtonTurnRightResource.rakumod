# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::button::TouchButtonResource;
my $jci_TouchButtonTurnRightResource;
my $jsf_TouchButtonTurnRightResource__instance = Any;

class org::allbinary::input::motion::button::TouchButtonTurnRightResource is org::allbinary::input::motion::button::TouchButtonResource {

    submethod TWEAK() { $jci_TouchButtonTurnRightResource or org::allbinary::input::motion::button::TouchButtonTurnRightResource.jclinit; }

    method jclinit() {
        return if $jci_TouchButtonTurnRightResource;
        $jci_TouchButtonTurnRightResource = True;
        org::allbinary::input::motion::button::TouchButtonResource.jclinit;
        $jsf_TouchButtonTurnRightResource__instance = JR.c('org::allbinary::input::motion::button::TouchButtonTurnRightResource').new.jinit_TouchButtonTurnRightResource_0();
    }
    method jsget_instance() is rw { $jci_TouchButtonTurnRightResource or org::allbinary::input::motion::button::TouchButtonTurnRightResource.jclinit; $jsf_TouchButtonTurnRightResource__instance }

    method initFields_TouchButtonTurnRightResource() {
        self;
    }
    method getInstance_0() {
        $jci_TouchButtonTurnRightResource or org::allbinary::input::motion::button::TouchButtonTurnRightResource.jclinit;
        return $jsf_TouchButtonTurnRightResource__instance;
    }
    method jinit_TouchButtonTurnRightResource_0() {
        self.jinit_TouchButtonResource_2('/touch_button_turn_right_arrow_64_by_64.png', '/touch_button_turn_right_arrow_hint_64_by_64.png');
        self.initFields_TouchButtonTurnRightResource();
        self;
    }
}


JR.register('org::allbinary::input::motion::button::TouchButtonTurnRightResource', org::allbinary::input::motion::button::TouchButtonTurnRightResource);

