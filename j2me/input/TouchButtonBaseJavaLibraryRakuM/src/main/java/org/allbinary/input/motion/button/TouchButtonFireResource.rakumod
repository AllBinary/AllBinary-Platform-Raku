# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::button::TouchButtonResource;
my $jci_TouchButtonFireResource;
my $jsf_TouchButtonFireResource__instance = Any;

class org::allbinary::input::motion::button::TouchButtonFireResource is org::allbinary::input::motion::button::TouchButtonResource {

    submethod TWEAK() { $jci_TouchButtonFireResource or org::allbinary::input::motion::button::TouchButtonFireResource.jclinit; }

    method jclinit() {
        return if $jci_TouchButtonFireResource;
        $jci_TouchButtonFireResource = True;
        org::allbinary::input::motion::button::TouchButtonResource.jclinit;
        $jsf_TouchButtonFireResource__instance = JR.c('org::allbinary::input::motion::button::TouchButtonFireResource').new.jinit_TouchButtonFireResource_0();
    }
    method jsget_instance() is rw { $jci_TouchButtonFireResource or org::allbinary::input::motion::button::TouchButtonFireResource.jclinit; $jsf_TouchButtonFireResource__instance }

    method initFields_TouchButtonFireResource() {
        self;
    }
    method getInstance_0() {
        $jci_TouchButtonFireResource or org::allbinary::input::motion::button::TouchButtonFireResource.jclinit;
        return $jsf_TouchButtonFireResource__instance;
    }
    method jinit_TouchButtonFireResource_0() {
        self.jinit_TouchButtonResource_2('/touch_button_fire_64_by_64.png', '/touch_button_fire_hint_64_by_64.png');
        self.initFields_TouchButtonFireResource();
        self;
    }
}


JR.register('org::allbinary::input::motion::button::TouchButtonFireResource', org::allbinary::input::motion::button::TouchButtonFireResource);

