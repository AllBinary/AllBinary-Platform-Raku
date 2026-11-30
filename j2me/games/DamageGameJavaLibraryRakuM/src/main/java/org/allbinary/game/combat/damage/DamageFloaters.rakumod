# Generated Code Do Not Modify
# package org.allbinary.game.combat.damage
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::Paintable;
my $jci_DamageFloaters;
my $jsf_DamageFloaters__SINGLETON = Any;

class org::allbinary::game::combat::damage::DamageFloaters is org::allbinary::graphics::paint::Paintable {

    submethod TWEAK() { $jci_DamageFloaters or org::allbinary::game::combat::damage::DamageFloaters.jclinit; }

    method jclinit() {
        return if $jci_DamageFloaters;
        $jci_DamageFloaters = True;
        org::allbinary::graphics::paint::Paintable.jclinit;
        $jsf_DamageFloaters__SINGLETON = JR.c('org::allbinary::game::combat::damage::DamageFloaters').new.jinit_DamageFloaters_0();
    }
    method jsget_SINGLETON() is rw { $jci_DamageFloaters or org::allbinary::game::combat::damage::DamageFloaters.jclinit; $jsf_DamageFloaters__SINGLETON }

    method initFields_DamageFloaters() {
        self;
    }

    method jinit_DamageFloaters_0() {
        self.jinit_Paintable_0();
        self.initFields_DamageFloaters();
        self;
    }
    method getInstance_0() {
        $jci_DamageFloaters or org::allbinary::game::combat::damage::DamageFloaters.jclinit;
        return $jsf_DamageFloaters__SINGLETON;
    }
    method add_1($damage is copy) {
    }
}


JR.register('org::allbinary::game::combat::damage::DamageFloaters', org::allbinary::game::combat::damage::DamageFloaters);

