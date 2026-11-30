# Generated Code Do Not Modify
# package org.allbinary.game.combat.damage
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::combat::damage::DamageableInterface;
my $jci_DamageableBaseBehavior;
my $jsf_DamageableBaseBehavior__instance = Any;

class org::allbinary::game::combat::damage::DamageableBaseBehavior is java::lang::Object does org::allbinary::game::combat::damage::DamageableInterface {

    submethod TWEAK() { $jci_DamageableBaseBehavior or org::allbinary::game::combat::damage::DamageableBaseBehavior.jclinit; }

    method jclinit() {
        return if $jci_DamageableBaseBehavior;
        $jci_DamageableBaseBehavior = True;
        $jsf_DamageableBaseBehavior__instance = JR.c('org::allbinary::game::combat::damage::DamageableBaseBehavior').new.jinit_DamageableBaseBehavior_0();
    }
    method jsget_instance() is rw { $jci_DamageableBaseBehavior or org::allbinary::game::combat::damage::DamageableBaseBehavior.jclinit; $jsf_DamageableBaseBehavior__instance }

    method initFields_DamageableBaseBehavior() {
        self;
    }

    method jinit_DamageableBaseBehavior_0() {
        self.jinit_Object_0();
        self.initFields_DamageableBaseBehavior();
        self;
    }
    method getInstance_0() {
        $jci_DamageableBaseBehavior or org::allbinary::game::combat::damage::DamageableBaseBehavior.jclinit;
        return $jsf_DamageableBaseBehavior__instance;
    }
    method getName_0() {
        return JR.getClass(self).getName_0();
    }
    method damage_2($damage is copy, $damageType is copy) {
    }
    method getDamage_1($damageType is copy) {
        return 6000;
    }
}


JR.register('org::allbinary::game::combat::damage::DamageableBaseBehavior', org::allbinary::game::combat::damage::DamageableBaseBehavior);

