# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::button::TouchButtonResource;
my $jci_TouchButtonStrafeLeftResource;
my $jsf_TouchButtonStrafeLeftResource__instance = Any;

class org::allbinary::input::motion::button::TouchButtonStrafeLeftResource is org::allbinary::input::motion::button::TouchButtonResource {

    submethod TWEAK() { $jci_TouchButtonStrafeLeftResource or org::allbinary::input::motion::button::TouchButtonStrafeLeftResource.jclinit; }

    method jclinit() {
        return if $jci_TouchButtonStrafeLeftResource;
        $jci_TouchButtonStrafeLeftResource = True;
        org::allbinary::input::motion::button::TouchButtonResource.jclinit;
        $jsf_TouchButtonStrafeLeftResource__instance = JR.c('org::allbinary::input::motion::button::TouchButtonStrafeLeftResource').new.jinit_TouchButtonStrafeLeftResource_0();
    }
    method jsget_instance() is rw { $jci_TouchButtonStrafeLeftResource or org::allbinary::input::motion::button::TouchButtonStrafeLeftResource.jclinit; $jsf_TouchButtonStrafeLeftResource__instance }

    method initFields_TouchButtonStrafeLeftResource() {
        self;
    }
    method getInstance_0() {
        $jci_TouchButtonStrafeLeftResource or org::allbinary::input::motion::button::TouchButtonStrafeLeftResource.jclinit;
        return $jsf_TouchButtonStrafeLeftResource__instance;
    }
    method jinit_TouchButtonStrafeLeftResource_0() {
        self.jinit_TouchButtonResource_2('/touch_button_strafe_left_arrow_64_by_64.png', '/touch_button_strafe_left_arrow_hint_64_by_64.png');
        self.initFields_TouchButtonStrafeLeftResource();
        self;
    }
}


JR.register('org::allbinary::input::motion::button::TouchButtonStrafeLeftResource', org::allbinary::input::motion::button::TouchButtonStrafeLeftResource);

