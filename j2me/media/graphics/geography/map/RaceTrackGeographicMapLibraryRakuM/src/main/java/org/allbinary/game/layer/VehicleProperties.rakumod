# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_VehicleProperties;

class org::allbinary::game::layer::VehicleProperties is java::lang::Object {
    has $.jf_velocityProperties is rw = Any;
    has $.jf_vehicleFrictionProperties is rw = Any;

    submethod TWEAK() { $jci_VehicleProperties or org::allbinary::game::layer::VehicleProperties.jclinit; }

    method jclinit() {
        return if $jci_VehicleProperties;
        $jci_VehicleProperties = True;
    }

    method initFields_VehicleProperties() {
        self;
    }
    method jinit_VehicleProperties_2($velocityProperties is copy, $vehicleFrictionProperties is copy) {
        self.jinit_Object_0();
        self.initFields_VehicleProperties();
        $!jf_velocityProperties = $velocityProperties;
        $!jf_vehicleFrictionProperties = $vehicleFrictionProperties;
        self;
    }
    method getVehicleFrictionProperties_0() {
        return $!jf_vehicleFrictionProperties;
    }
    method setVehicleFrictionProperties_1($vehicleFrictionProperties is copy) {
        $!jf_vehicleFrictionProperties = $vehicleFrictionProperties;
    }
    method getVelocityProperties_0() {
        return $!jf_velocityProperties;
    }
}


JR.register('org::allbinary::game::layer::VehicleProperties', org::allbinary::game::layer::VehicleProperties);

