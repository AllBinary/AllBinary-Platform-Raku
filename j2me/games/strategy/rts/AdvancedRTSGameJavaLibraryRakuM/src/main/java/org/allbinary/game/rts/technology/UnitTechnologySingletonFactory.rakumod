# Generated Code Do Not Modify
# package org.allbinary.game.rts.technology
use v6.d;
need JR;
need java::lang::Object;
my $jci_UnitTechnologySingletonFactory;
my $jsf_UnitTechnologySingletonFactory__instance = Any;

class org::allbinary::game::rts::technology::UnitTechnologySingletonFactory is java::lang::Object {
    has $.jf_damage is rw = 0;
    has $.jf_health is rw = 0;
    has $.jf_reload is rw = 0;
    has $.jf_repair is rw = 0;
    has $.jf_speed is rw = 0;

    submethod TWEAK() { $jci_UnitTechnologySingletonFactory or org::allbinary::game::rts::technology::UnitTechnologySingletonFactory.jclinit; }

    method jclinit() {
        return if $jci_UnitTechnologySingletonFactory;
        $jci_UnitTechnologySingletonFactory = True;
        $jsf_UnitTechnologySingletonFactory__instance = JR.c('org::allbinary::game::rts::technology::UnitTechnologySingletonFactory').new.jinit_UnitTechnologySingletonFactory_0();
    }
    method jsget_instance() is rw { $jci_UnitTechnologySingletonFactory or org::allbinary::game::rts::technology::UnitTechnologySingletonFactory.jclinit; $jsf_UnitTechnologySingletonFactory__instance }

    method initFields_UnitTechnologySingletonFactory() {
        self;
    }
    method getInstance_0() {
        $jci_UnitTechnologySingletonFactory or org::allbinary::game::rts::technology::UnitTechnologySingletonFactory.jclinit;
        return $jsf_UnitTechnologySingletonFactory__instance;
    }
    method jinit_UnitTechnologySingletonFactory_0() {
        self.jinit_Object_0();
        self.initFields_UnitTechnologySingletonFactory();
        self;
    }
    method init_0() {
        self.setDamage_1(0);
        self.setHealth_1(0);
        self.setReload_1(0);
        self.setRepair_1(0);
        self.setSpeed_1(0);
    }
    method getDamage_0() {
        return $!jf_damage;
    }
    method setDamage_1($damage is copy) {
        $!jf_damage = $damage;
    }
    method getHealth_0() {
        return $!jf_health;
    }
    method setHealth_1($health is copy) {
        $!jf_health = $health;
    }
    method getReload_0() {
        return $!jf_reload;
    }
    method setReload_1($reload is copy) {
        $!jf_reload = $reload;
    }
    method getRepair_0() {
        return $!jf_repair;
    }
    method setRepair_1($repair is copy) {
        $!jf_repair = $repair;
    }
    method getSpeed_0() {
        return $!jf_speed;
    }
    method setSpeed_1($speed is copy) {
        $!jf_speed = $speed;
    }
}


JR.register('org::allbinary::game::rts::technology::UnitTechnologySingletonFactory', org::allbinary::game::rts::technology::UnitTechnologySingletonFactory);

