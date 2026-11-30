# Generated Code Do Not Modify
# package org.allbinary.game.combat.weapon
use v6.d;
need JR;
need java::lang::Object;
my $jci_SimpleWeaponProperties;

class org::allbinary::game::combat::weapon::SimpleWeaponProperties is java::lang::Object {
    has $.jf_damage is rw = 0;
    has $.jf_dissipation is rw = 0;
    has $.jf_range is rw = 0;

    submethod TWEAK() { $jci_SimpleWeaponProperties or org::allbinary::game::combat::weapon::SimpleWeaponProperties.jclinit; }

    method jclinit() {
        return if $jci_SimpleWeaponProperties;
        $jci_SimpleWeaponProperties = True;
    }

    method initFields_SimpleWeaponProperties() {
        self;
    }

    method jinit_SimpleWeaponProperties_0() {
        self.jinit_Object_0();
        self.initFields_SimpleWeaponProperties();
        self;
    }
    method set_1($simpleWeaponProperties is copy) {
        self.setDamage_1($simpleWeaponProperties.getDamage_0());
        self.setDissipation_1($simpleWeaponProperties.getDissipation_0());
        self.setRange_1($simpleWeaponProperties.getRange_0());
    }
    method setDamage_1($damage is copy) {
        $!jf_damage = $damage;
    }
    method getDamage_0() {
        return $!jf_damage;
    }
    method setDissipation_1($dissipation is copy) {
        $!jf_dissipation = $dissipation;
    }
    method getDissipation_0() {
        return $!jf_dissipation;
    }
    method getRange_0() {
        return $!jf_range;
    }
    method setRange_1($range is copy) {
        $!jf_range = $range;
    }
}


JR.register('org::allbinary::game::combat::weapon::SimpleWeaponProperties', org::allbinary::game::combat::weapon::SimpleWeaponProperties);

