# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::button::TouchButtonResource;
my $jci_TouchButtonReverseResource;
my $jsf_TouchButtonReverseResource__instance = Any;

class org::allbinary::input::motion::button::TouchButtonReverseResource is org::allbinary::input::motion::button::TouchButtonResource {

    submethod TWEAK() { $jci_TouchButtonReverseResource or org::allbinary::input::motion::button::TouchButtonReverseResource.jclinit; }

    method jclinit() {
        return if $jci_TouchButtonReverseResource;
        $jci_TouchButtonReverseResource = True;
        org::allbinary::input::motion::button::TouchButtonResource.jclinit;
        $jsf_TouchButtonReverseResource__instance = JR.c('org::allbinary::input::motion::button::TouchButtonReverseResource').new.jinit_TouchButtonReverseResource_0();
    }
    method jsget_instance() is rw { $jci_TouchButtonReverseResource or org::allbinary::input::motion::button::TouchButtonReverseResource.jclinit; $jsf_TouchButtonReverseResource__instance }

    method initFields_TouchButtonReverseResource() {
        self;
    }
    method getInstance_0() {
        $jci_TouchButtonReverseResource or org::allbinary::input::motion::button::TouchButtonReverseResource.jclinit;
        return $jsf_TouchButtonReverseResource__instance;
    }
    method jinit_TouchButtonReverseResource_0() {
        self.jinit_TouchButtonResource_2('/touch_button_reverse_64_by_64.png', '/touch_button_reverse_hint_64_by_64.png');
        self.initFields_TouchButtonReverseResource();
        self;
    }
}


JR.register('org::allbinary::input::motion::button::TouchButtonReverseResource', org::allbinary::input::motion::button::TouchButtonReverseResource);

