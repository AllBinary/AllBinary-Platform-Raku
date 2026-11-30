# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup.life
use v6.d;
need JR;
need java::lang::Object;
my $jci_LifeResources;
my $jsf_LifeResources__SINGLETON = Any;

class org::allbinary::game::ag::layer::pickup::life::LifeResources is java::lang::Object {
    has $.jf_RESOURCE is rw = Any;

    submethod TWEAK() { $jci_LifeResources or org::allbinary::game::ag::layer::pickup::life::LifeResources.jclinit; }

    method jclinit() {
        return if $jci_LifeResources;
        $jci_LifeResources = True;
        $jsf_LifeResources__SINGLETON = JR.c('org::allbinary::game::ag::layer::pickup::life::LifeResources').new.jinit_LifeResources_0();
    }
    method jsget_SINGLETON() is rw { $jci_LifeResources or org::allbinary::game::ag::layer::pickup::life::LifeResources.jclinit; $jsf_LifeResources__SINGLETON }

    method initFields_LifeResources() {
        $!jf_RESOURCE = 'life_drop_20_by_20.png';
        self;
    }
    method jinit_LifeResources_0() {
        self.jinit_Object_0();
        self.initFields_LifeResources();
        self;
    }
    method getInstance_0() {
        $jci_LifeResources or org::allbinary::game::ag::layer::pickup::life::LifeResources.jclinit;
        return $jsf_LifeResources__SINGLETON;
    }
}


JR.register('org::allbinary::game::ag::layer::pickup::life::LifeResources', org::allbinary::game::ag::layer::pickup::life::LifeResources);

