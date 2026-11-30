# Generated Code Do Not Modify
# package org.allbinary.game.combat.damage
use v6.d;
need JR;
need java::lang::Object;
my $jci_ExplosionResources;
my $jsf_ExplosionResources__instance = Any;

class org::allbinary::game::combat::damage::ExplosionResources is java::lang::Object {
    has $.jf_EXPLOSION_90_RESOURCE is rw = Any;
    has $.jf_EXPLOSION_60_RESOURCE is rw = Any;
    has $.jf_HALF_EXPLOSION_RESOURCE is rw = Any;
    has $.jf_THIRD_EXPLOSION_RESOURCE is rw = Any;

    submethod TWEAK() { $jci_ExplosionResources or org::allbinary::game::combat::damage::ExplosionResources.jclinit; }

    method jclinit() {
        return if $jci_ExplosionResources;
        $jci_ExplosionResources = True;
        $jsf_ExplosionResources__instance = JR.c('org::allbinary::game::combat::damage::ExplosionResources').new.jinit_ExplosionResources_0();
    }
    method jsget_instance() is rw { $jci_ExplosionResources or org::allbinary::game::combat::damage::ExplosionResources.jclinit; $jsf_ExplosionResources__instance }

    method initFields_ExplosionResources() {
        $!jf_EXPLOSION_90_RESOURCE = '/explosion_sprite_90_by_90.png';
        $!jf_EXPLOSION_60_RESOURCE = '/explosion_sprite_60_by_60.png';
        $!jf_HALF_EXPLOSION_RESOURCE = '/explosion_sprite_30_by_30.png';
        $!jf_THIRD_EXPLOSION_RESOURCE = '/explosion_sprite_15_by_15.png';
        self;
    }
    method getInstance_0() {
        $jci_ExplosionResources or org::allbinary::game::combat::damage::ExplosionResources.jclinit;
        return $jsf_ExplosionResources__instance;
    }
    method jinit_ExplosionResources_0() {
        self.jinit_Object_0();
        self.initFields_ExplosionResources();
        self;
    }
}


JR.register('org::allbinary::game::combat::damage::ExplosionResources', org::allbinary::game::combat::damage::ExplosionResources);

