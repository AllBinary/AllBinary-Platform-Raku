# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::physics::FrictionProperties;
my $jci_CharacterFrictionProperties;

class org::allbinary::game::behavior::topview::CharacterFrictionProperties is org::allbinary::game::physics::FrictionProperties {
    has $.jf_WATER_FRICTION_NOMINATOR is rw = 0;
    has $.jf_AIR_FRICTION_NOMINATOR is rw = 0;
    has $.jf_COLLISION_FRICTION_NOMINATOR is rw = 0;

    submethod TWEAK() { $jci_CharacterFrictionProperties or org::allbinary::game::behavior::topview::CharacterFrictionProperties.jclinit; }

    method jclinit() {
        return if $jci_CharacterFrictionProperties;
        $jci_CharacterFrictionProperties = True;
        org::allbinary::game::physics::FrictionProperties.jclinit;
    }

    method initFields_CharacterFrictionProperties() {
        self;
    }
    method jinit_CharacterFrictionProperties_3($airFriction is copy, $waterFriction is copy, $collisionFriction is copy) {
        self.jinit_FrictionProperties_0();
        self.initFields_CharacterFrictionProperties();
        $!jf_AIR_FRICTION_NOMINATOR = JR.i32(JR.c('org::allbinary::game::physics::friction::FrictionData').getFrictionDenominator_0() - $airFriction);
        $!jf_COLLISION_FRICTION_NOMINATOR = JR.i32(JR.c('org::allbinary::game::physics::friction::FrictionData').getFrictionDenominator_0() - $collisionFriction);
        $!jf_WATER_FRICTION_NOMINATOR = JR.i32(JR.c('org::allbinary::game::physics::friction::FrictionData').getFrictionDenominator_0() - $waterFriction);
        self;
    }
    method getWATER_FRICTION_NOMINATOR_0() {
        return $!jf_WATER_FRICTION_NOMINATOR;
    }
    method getAIR_FRICTION_NOMINATOR_0() {
        return $!jf_AIR_FRICTION_NOMINATOR;
    }
    method getCOLLISION_FRICTION_NOMINATOR_0() {
        return $!jf_COLLISION_FRICTION_NOMINATOR;
    }
}


JR.register('org::allbinary::game::behavior::topview::CharacterFrictionProperties', org::allbinary::game::behavior::topview::CharacterFrictionProperties);

