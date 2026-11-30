# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::button::TouchButtonResource;
my $jci_TouchButtonBlankResource;
my $jsf_TouchButtonBlankResource__instance = Any;

class org::allbinary::input::motion::button::TouchButtonBlankResource is org::allbinary::input::motion::button::TouchButtonResource {

    submethod TWEAK() { $jci_TouchButtonBlankResource or org::allbinary::input::motion::button::TouchButtonBlankResource.jclinit; }

    method jclinit() {
        return if $jci_TouchButtonBlankResource;
        $jci_TouchButtonBlankResource = True;
        org::allbinary::input::motion::button::TouchButtonResource.jclinit;
        $jsf_TouchButtonBlankResource__instance = JR.c('org::allbinary::input::motion::button::TouchButtonBlankResource').new.jinit_TouchButtonBlankResource_0();
    }
    method jsget_instance() is rw { $jci_TouchButtonBlankResource or org::allbinary::input::motion::button::TouchButtonBlankResource.jclinit; $jsf_TouchButtonBlankResource__instance }

    method initFields_TouchButtonBlankResource() {
        self;
    }
    method getInstance_0() {
        $jci_TouchButtonBlankResource or org::allbinary::input::motion::button::TouchButtonBlankResource.jclinit;
        return $jsf_TouchButtonBlankResource__instance;
    }
    method jinit_TouchButtonBlankResource_0() {
        self.jinit_TouchButtonResource_2('/touch_button_64_by_64.png', '/touch_button_hint_64_by_64.png');
        self.initFields_TouchButtonBlankResource();
        self;
    }
}


JR.register('org::allbinary::input::motion::button::TouchButtonBlankResource', org::allbinary::input::motion::button::TouchButtonBlankResource);

