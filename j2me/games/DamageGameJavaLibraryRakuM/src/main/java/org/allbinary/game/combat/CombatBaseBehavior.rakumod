# Generated Code Do Not Modify
# package org.allbinary.game.combat
use v6.d;
need JR;
need java::lang::Object;
my $jci_CombatBaseBehavior;
my $jsf_CombatBaseBehavior__NULL_COMBAT_BEHAVIOR = Any;

class org::allbinary::game::combat::CombatBaseBehavior is java::lang::Object {
    has $.jf_damageableBaseBehavior is rw = Any;
    has $.jf_destroyableBaseBehavior is rw = Any;
    has $.jf_readyForExplosion is rw = False;

    submethod TWEAK() { $jci_CombatBaseBehavior or org::allbinary::game::combat::CombatBaseBehavior.jclinit; }

    method jclinit() {
        return if $jci_CombatBaseBehavior;
        $jci_CombatBaseBehavior = True;
        $jsf_CombatBaseBehavior__NULL_COMBAT_BEHAVIOR = JR.c('org::allbinary::game::combat::CombatBaseBehavior').new.jinit_CombatBaseBehavior_2(JR.c('org::allbinary::game::combat::damage::DamageableBaseBehavior').getInstance_0(), JR.c('org::allbinary::game::combat::destroy::DestroyableBaseBehavior').getInstance_0());
    }
    method jsget_NULL_COMBAT_BEHAVIOR() is rw { $jci_CombatBaseBehavior or org::allbinary::game::combat::CombatBaseBehavior.jclinit; $jsf_CombatBaseBehavior__NULL_COMBAT_BEHAVIOR }

    method initFields_CombatBaseBehavior() {
        self;
    }
    method jinit_CombatBaseBehavior_2($damageableBaseBehavior is copy, $destroyableBaseBehavior is copy) {
        self.jinit_Object_0();
        self.initFields_CombatBaseBehavior();
        $!jf_damageableBaseBehavior = $damageableBaseBehavior;
        $!jf_destroyableBaseBehavior = $destroyableBaseBehavior;
        self;
    }
    method getDamageableBaseBehavior_0() {
        return $!jf_damageableBaseBehavior;
    }
    method getDestroyableBaseBehavior_0() {
        return $!jf_destroyableBaseBehavior;
    }
    method isReadyForExplosion_0() {
        return $!jf_readyForExplosion;
    }
    method setReadyForExplosion_1($readyForExplosion is copy) {
        $!jf_readyForExplosion = $readyForExplosion;
    }
}


JR.register('org::allbinary::game::combat::CombatBaseBehavior', org::allbinary::game::combat::CombatBaseBehavior);

