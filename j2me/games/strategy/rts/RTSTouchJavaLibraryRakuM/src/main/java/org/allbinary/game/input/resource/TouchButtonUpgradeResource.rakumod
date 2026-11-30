# Generated Code Do Not Modify
# package org.allbinary.game.input.resource
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::button::TouchButtonResource;
my $jci_TouchButtonUpgradeResource;
my $jsf_TouchButtonUpgradeResource__instance = Any;

class org::allbinary::game::input::resource::TouchButtonUpgradeResource is org::allbinary::input::motion::button::TouchButtonResource {

    submethod TWEAK() { $jci_TouchButtonUpgradeResource or org::allbinary::game::input::resource::TouchButtonUpgradeResource.jclinit; }

    method jclinit() {
        return if $jci_TouchButtonUpgradeResource;
        $jci_TouchButtonUpgradeResource = True;
        org::allbinary::input::motion::button::TouchButtonResource.jclinit;
        $jsf_TouchButtonUpgradeResource__instance = JR.c('org::allbinary::game::input::resource::TouchButtonUpgradeResource').new.jinit_TouchButtonUpgradeResource_0();
    }
    method jsget_instance() is rw { $jci_TouchButtonUpgradeResource or org::allbinary::game::input::resource::TouchButtonUpgradeResource.jclinit; $jsf_TouchButtonUpgradeResource__instance }

    method initFields_TouchButtonUpgradeResource() {
        self;
    }
    method getInstance_0() {
        $jci_TouchButtonUpgradeResource or org::allbinary::game::input::resource::TouchButtonUpgradeResource.jclinit;
        return $jsf_TouchButtonUpgradeResource__instance;
    }
    method jinit_TouchButtonUpgradeResource_0() {
        self.jinit_TouchButtonResource_2('/touch_button_upgrade_64_by_64.png', '/touch_button_upgrade_hint_64_by_64.png');
        self.initFields_TouchButtonUpgradeResource();
        self;
    }
}


JR.register('org::allbinary::game::input::resource::TouchButtonUpgradeResource', org::allbinary::game::input::resource::TouchButtonUpgradeResource);

