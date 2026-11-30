# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::button::TouchButtonResource;
my $jci_TouchButtonUpResource;
my $jsf_TouchButtonUpResource__instance = Any;

class org::allbinary::input::motion::button::TouchButtonUpResource is org::allbinary::input::motion::button::TouchButtonResource {

    submethod TWEAK() { $jci_TouchButtonUpResource or org::allbinary::input::motion::button::TouchButtonUpResource.jclinit; }

    method jclinit() {
        return if $jci_TouchButtonUpResource;
        $jci_TouchButtonUpResource = True;
        org::allbinary::input::motion::button::TouchButtonResource.jclinit;
        $jsf_TouchButtonUpResource__instance = JR.c('org::allbinary::input::motion::button::TouchButtonUpResource').new.jinit_TouchButtonUpResource_0();
    }
    method jsget_instance() is rw { $jci_TouchButtonUpResource or org::allbinary::input::motion::button::TouchButtonUpResource.jclinit; $jsf_TouchButtonUpResource__instance }

    method initFields_TouchButtonUpResource() {
        self;
    }
    method getInstance_0() {
        $jci_TouchButtonUpResource or org::allbinary::input::motion::button::TouchButtonUpResource.jclinit;
        return $jsf_TouchButtonUpResource__instance;
    }
    method jinit_TouchButtonUpResource_0() {
        self.jinit_TouchButtonResource_2('/touch_button_up_arrow_64_by_64.png', '/touch_button_up_arrow_hint_64_by_64.png');
        self.initFields_TouchButtonUpResource();
        self;
    }
}


JR.register('org::allbinary::input::motion::button::TouchButtonUpResource', org::allbinary::input::motion::button::TouchButtonUpResource);

