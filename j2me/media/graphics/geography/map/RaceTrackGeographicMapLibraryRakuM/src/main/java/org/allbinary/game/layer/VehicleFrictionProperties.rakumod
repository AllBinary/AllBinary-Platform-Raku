# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::physics::FrictionProperties;
my $jci_VehicleFrictionProperties;

class org::allbinary::game::layer::VehicleFrictionProperties is org::allbinary::game::physics::FrictionProperties {
    has $.jf_TIRE_FRICTION_NOMINATOR is rw = 0;
    has $.jf_BRAKE_FRICTION_NOMINATOR is rw = 0;
    has $.jf_AIR_FRICTION_NOMINATOR is rw = 0;
    has $.jf_CRASH_FRICTION_NOMINATOR is rw = 0;

    submethod TWEAK() { $jci_VehicleFrictionProperties or org::allbinary::game::layer::VehicleFrictionProperties.jclinit; }

    method jclinit() {
        return if $jci_VehicleFrictionProperties;
        $jci_VehicleFrictionProperties = True;
        org::allbinary::game::physics::FrictionProperties.jclinit;
    }

    method initFields_VehicleFrictionProperties() {
        self;
    }
    method jinit_VehicleFrictionProperties_4($tireFriction is copy, $brakeFriction is copy, $airFriction is copy, $crashFriction is copy) {
        self.jinit_FrictionProperties_0();
        self.initFields_VehicleFrictionProperties();
        $!jf_TIRE_FRICTION_NOMINATOR = JR.i32(JR.c('org::allbinary::game::physics::friction::FrictionData').getFrictionDenominator_0() - $tireFriction);
        $!jf_BRAKE_FRICTION_NOMINATOR = JR.i32(JR.c('org::allbinary::game::physics::friction::FrictionData').getFrictionDenominator_0() - $brakeFriction);
        $!jf_AIR_FRICTION_NOMINATOR = JR.i32(JR.c('org::allbinary::game::physics::friction::FrictionData').getFrictionDenominator_0() - $airFriction);
        $!jf_CRASH_FRICTION_NOMINATOR = JR.i32(JR.c('org::allbinary::game::physics::friction::FrictionData').getFrictionDenominator_0() - $crashFriction);
        self;
    }
    method getTireFrictionNominator_0() {
        return $!jf_TIRE_FRICTION_NOMINATOR;
    }
    method getBrakeFrictionNominator_0() {
        return $!jf_BRAKE_FRICTION_NOMINATOR;
    }
    method getAirFrictionNominator_0() {
        return $!jf_AIR_FRICTION_NOMINATOR;
    }
    method getCrashFrictionNominator_0() {
        return $!jf_CRASH_FRICTION_NOMINATOR;
    }
}


JR.register('org::allbinary::game::layer::VehicleFrictionProperties', org::allbinary::game::layer::VehicleFrictionProperties);

