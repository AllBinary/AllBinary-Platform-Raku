# Generated Code Do Not Modify
# package org.allbinary.game.input.resource
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::button::TouchButtonResource;
my $jci_TouchButtonDowngradeResource;
my $jsf_TouchButtonDowngradeResource__instance = Any;

class org::allbinary::game::input::resource::TouchButtonDowngradeResource is org::allbinary::input::motion::button::TouchButtonResource {

    submethod TWEAK() { $jci_TouchButtonDowngradeResource or org::allbinary::game::input::resource::TouchButtonDowngradeResource.jclinit; }

    method jclinit() {
        return if $jci_TouchButtonDowngradeResource;
        $jci_TouchButtonDowngradeResource = True;
        org::allbinary::input::motion::button::TouchButtonResource.jclinit;
        $jsf_TouchButtonDowngradeResource__instance = JR.c('org::allbinary::game::input::resource::TouchButtonDowngradeResource').new.jinit_TouchButtonDowngradeResource_0();
    }
    method jsget_instance() is rw { $jci_TouchButtonDowngradeResource or org::allbinary::game::input::resource::TouchButtonDowngradeResource.jclinit; $jsf_TouchButtonDowngradeResource__instance }

    method initFields_TouchButtonDowngradeResource() {
        self;
    }
    method getInstance_0() {
        $jci_TouchButtonDowngradeResource or org::allbinary::game::input::resource::TouchButtonDowngradeResource.jclinit;
        return $jsf_TouchButtonDowngradeResource__instance;
    }
    method jinit_TouchButtonDowngradeResource_0() {
        self.jinit_TouchButtonResource_2('/touch_button_downgrade_64_by_64.png', '/touch_button_downgrade_hint_64_by_64.png');
        self.initFields_TouchButtonDowngradeResource();
        self;
    }
}


JR.register('org::allbinary::game::input::resource::TouchButtonDowngradeResource', org::allbinary::game::input::resource::TouchButtonDowngradeResource);

