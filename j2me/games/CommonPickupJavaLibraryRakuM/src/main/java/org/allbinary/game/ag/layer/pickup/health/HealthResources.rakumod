# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup.health
use v6.d;
need JR;
need java::lang::Object;
my $jci_HealthResources;
my $jsf_HealthResources__SINGLETON = Any;

class org::allbinary::game::ag::layer::pickup::health::HealthResources is java::lang::Object {
    has $.jf_RESOURCE is rw = Any;

    submethod TWEAK() { $jci_HealthResources or org::allbinary::game::ag::layer::pickup::health::HealthResources.jclinit; }

    method jclinit() {
        return if $jci_HealthResources;
        $jci_HealthResources = True;
        $jsf_HealthResources__SINGLETON = JR.c('org::allbinary::game::ag::layer::pickup::health::HealthResources').new.jinit_HealthResources_0();
    }
    method jsget_SINGLETON() is rw { $jci_HealthResources or org::allbinary::game::ag::layer::pickup::health::HealthResources.jclinit; $jsf_HealthResources__SINGLETON }

    method initFields_HealthResources() {
        $!jf_RESOURCE = 'health_drop_20_by_20.png';
        self;
    }
    method jinit_HealthResources_0() {
        self.jinit_Object_0();
        self.initFields_HealthResources();
        self;
    }
    method getInstance_0() {
        $jci_HealthResources or org::allbinary::game::ag::layer::pickup::health::HealthResources.jclinit;
        return $jsf_HealthResources__SINGLETON;
    }
}


JR.register('org::allbinary::game::ag::layer::pickup::health::HealthResources', org::allbinary::game::ag::layer::pickup::health::HealthResources);

