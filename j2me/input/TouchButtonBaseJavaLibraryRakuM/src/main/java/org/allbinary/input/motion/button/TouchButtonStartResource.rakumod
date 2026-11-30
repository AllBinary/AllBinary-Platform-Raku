# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::button::TouchButtonResource;
my $jci_TouchButtonStartResource;
my $jsf_TouchButtonStartResource__instance = Any;

class org::allbinary::input::motion::button::TouchButtonStartResource is org::allbinary::input::motion::button::TouchButtonResource {

    submethod TWEAK() { $jci_TouchButtonStartResource or org::allbinary::input::motion::button::TouchButtonStartResource.jclinit; }

    method jclinit() {
        return if $jci_TouchButtonStartResource;
        $jci_TouchButtonStartResource = True;
        org::allbinary::input::motion::button::TouchButtonResource.jclinit;
        $jsf_TouchButtonStartResource__instance = JR.c('org::allbinary::input::motion::button::TouchButtonStartResource').new.jinit_TouchButtonStartResource_0();
    }
    method jsget_instance() is rw { $jci_TouchButtonStartResource or org::allbinary::input::motion::button::TouchButtonStartResource.jclinit; $jsf_TouchButtonStartResource__instance }

    method initFields_TouchButtonStartResource() {
        self;
    }
    method getInstance_0() {
        $jci_TouchButtonStartResource or org::allbinary::input::motion::button::TouchButtonStartResource.jclinit;
        return $jsf_TouchButtonStartResource__instance;
    }
    method jinit_TouchButtonStartResource_0() {
        self.jinit_TouchButtonResource_2('/touch_button_start_64_by_64.png', '/touch_button_start_hint_64_by_64.png');
        self.initFields_TouchButtonStartResource();
        self;
    }
}


JR.register('org::allbinary::input::motion::button::TouchButtonStartResource', org::allbinary::input::motion::button::TouchButtonStartResource);

