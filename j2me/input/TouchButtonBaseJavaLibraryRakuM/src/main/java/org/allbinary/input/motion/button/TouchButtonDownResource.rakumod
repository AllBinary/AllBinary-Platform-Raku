# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::button::TouchButtonResource;
my $jci_TouchButtonDownResource;
my $jsf_TouchButtonDownResource__instance = Any;

class org::allbinary::input::motion::button::TouchButtonDownResource is org::allbinary::input::motion::button::TouchButtonResource {

    submethod TWEAK() { $jci_TouchButtonDownResource or org::allbinary::input::motion::button::TouchButtonDownResource.jclinit; }

    method jclinit() {
        return if $jci_TouchButtonDownResource;
        $jci_TouchButtonDownResource = True;
        org::allbinary::input::motion::button::TouchButtonResource.jclinit;
        $jsf_TouchButtonDownResource__instance = JR.c('org::allbinary::input::motion::button::TouchButtonDownResource').new.jinit_TouchButtonDownResource_0();
    }
    method jsget_instance() is rw { $jci_TouchButtonDownResource or org::allbinary::input::motion::button::TouchButtonDownResource.jclinit; $jsf_TouchButtonDownResource__instance }

    method initFields_TouchButtonDownResource() {
        self;
    }
    method getInstance_0() {
        $jci_TouchButtonDownResource or org::allbinary::input::motion::button::TouchButtonDownResource.jclinit;
        return $jsf_TouchButtonDownResource__instance;
    }
    method jinit_TouchButtonDownResource_0() {
        self.jinit_TouchButtonResource_2('/touch_button_down_arrow_64_by_64.png', '/touch_button_down_arrow_hint_64_by_64.png');
        self.initFields_TouchButtonDownResource();
        self;
    }
}


JR.register('org::allbinary::input::motion::button::TouchButtonDownResource', org::allbinary::input::motion::button::TouchButtonDownResource);

