# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic
use v6.d;
need JR;
need java::lang::Object;
my $jci_HudResources;
my $jsf_HudResources__instance = Any;

class org::allbinary::game::ag::layer::hud::basic::HudResources is java::lang::Object {
    has $.jf_RESOURCE_LIFE is rw = Any;
    has $.jf_RESOURCE_HEALTH is rw = Any;

    submethod TWEAK() { $jci_HudResources or org::allbinary::game::ag::layer::hud::basic::HudResources.jclinit; }

    method jclinit() {
        return if $jci_HudResources;
        $jci_HudResources = True;
        $jsf_HudResources__instance = JR.c('org::allbinary::game::ag::layer::hud::basic::HudResources').new.jinit_HudResources_0();
    }
    method jsget_instance() is rw { $jci_HudResources or org::allbinary::game::ag::layer::hud::basic::HudResources.jclinit; $jsf_HudResources__instance }

    method initFields_HudResources() {
        $!jf_RESOURCE_LIFE = '/hud_life_10_by_10.png';
        $!jf_RESOURCE_HEALTH = '/hud_health_10_by_10.png';
        self;
    }
    method getInstance_0() {
        $jci_HudResources or org::allbinary::game::ag::layer::hud::basic::HudResources.jclinit;
        return $jsf_HudResources__instance;
    }
    method jinit_HudResources_0() {
        self.jinit_Object_0();
        self.initFields_HudResources();
        self;
    }
}


JR.register('org::allbinary::game::ag::layer::hud::basic::HudResources', org::allbinary::game::ag::layer::hud::basic::HudResources);

