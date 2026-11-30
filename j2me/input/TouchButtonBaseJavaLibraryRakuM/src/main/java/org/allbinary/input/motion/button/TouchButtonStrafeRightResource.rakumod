# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::button::TouchButtonResource;
my $jci_TouchButtonStrafeRightResource;
my $jsf_TouchButtonStrafeRightResource__instance = Any;

class org::allbinary::input::motion::button::TouchButtonStrafeRightResource is org::allbinary::input::motion::button::TouchButtonResource {

    submethod TWEAK() { $jci_TouchButtonStrafeRightResource or org::allbinary::input::motion::button::TouchButtonStrafeRightResource.jclinit; }

    method jclinit() {
        return if $jci_TouchButtonStrafeRightResource;
        $jci_TouchButtonStrafeRightResource = True;
        org::allbinary::input::motion::button::TouchButtonResource.jclinit;
        $jsf_TouchButtonStrafeRightResource__instance = JR.c('org::allbinary::input::motion::button::TouchButtonStrafeRightResource').new.jinit_TouchButtonStrafeRightResource_0();
    }
    method jsget_instance() is rw { $jci_TouchButtonStrafeRightResource or org::allbinary::input::motion::button::TouchButtonStrafeRightResource.jclinit; $jsf_TouchButtonStrafeRightResource__instance }

    method initFields_TouchButtonStrafeRightResource() {
        self;
    }
    method getInstance_0() {
        $jci_TouchButtonStrafeRightResource or org::allbinary::input::motion::button::TouchButtonStrafeRightResource.jclinit;
        return $jsf_TouchButtonStrafeRightResource__instance;
    }
    method jinit_TouchButtonStrafeRightResource_0() {
        self.jinit_TouchButtonResource_2('/touch_button_strafe_right_arrow_64_by_64.png', '/touch_button_strafe_right_arrow_hint_64_by_64.png');
        self.initFields_TouchButtonStrafeRightResource();
        self;
    }
}


JR.register('org::allbinary::input::motion::button::TouchButtonStrafeRightResource', org::allbinary::input::motion::button::TouchButtonStrafeRightResource);

