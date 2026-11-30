# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::button::TouchButtonResource;
my $jci_TouchButtonGenericActionResource;
my $jsf_TouchButtonGenericActionResource__instance = Any;

class org::allbinary::input::motion::button::TouchButtonGenericActionResource is org::allbinary::input::motion::button::TouchButtonResource {

    submethod TWEAK() { $jci_TouchButtonGenericActionResource or org::allbinary::input::motion::button::TouchButtonGenericActionResource.jclinit; }

    method jclinit() {
        return if $jci_TouchButtonGenericActionResource;
        $jci_TouchButtonGenericActionResource = True;
        org::allbinary::input::motion::button::TouchButtonResource.jclinit;
        $jsf_TouchButtonGenericActionResource__instance = JR.c('org::allbinary::input::motion::button::TouchButtonGenericActionResource').new.jinit_TouchButtonGenericActionResource_0();
    }
    method jsget_instance() is rw { $jci_TouchButtonGenericActionResource or org::allbinary::input::motion::button::TouchButtonGenericActionResource.jclinit; $jsf_TouchButtonGenericActionResource__instance }

    method initFields_TouchButtonGenericActionResource() {
        self;
    }
    method getInstance_0() {
        $jci_TouchButtonGenericActionResource or org::allbinary::input::motion::button::TouchButtonGenericActionResource.jclinit;
        return $jsf_TouchButtonGenericActionResource__instance;
    }
    method jinit_TouchButtonGenericActionResource_0() {
        self.jinit_TouchButtonResource_2('/touch_button_generic_action_64_by_64.png', '/touch_button_generic_action_hint_64_by_64.png');
        self.initFields_TouchButtonGenericActionResource();
        self;
    }
}


JR.register('org::allbinary::input::motion::button::TouchButtonGenericActionResource', org::allbinary::input::motion::button::TouchButtonGenericActionResource);

