# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
my $jci_RaceTrackFrictionProperties;

class org::allbinary::media::graphics::geography::map::racetrack::RaceTrackFrictionProperties is java::lang::Object {
    has $.jf_ROAD_FRICTION_NOMINATOR is rw = 0;
    has $.jf_GROUND_FRICTION_NOMINATOR is rw = 0;

    submethod TWEAK() { $jci_RaceTrackFrictionProperties or org::allbinary::media::graphics::geography::map::racetrack::RaceTrackFrictionProperties.jclinit; }

    method jclinit() {
        return if $jci_RaceTrackFrictionProperties;
        $jci_RaceTrackFrictionProperties = True;
    }

    method initFields_RaceTrackFrictionProperties() {
        self;
    }
    method jinit_RaceTrackFrictionProperties_2($roadFriction is copy, $groundFriction is copy) {
        self.jinit_Object_0();
        self.initFields_RaceTrackFrictionProperties();
        $!jf_ROAD_FRICTION_NOMINATOR = JR.i32(JR.c('org::allbinary::game::physics::friction::FrictionData').getFrictionDenominator_0() - $roadFriction);
        $!jf_GROUND_FRICTION_NOMINATOR = JR.i32(JR.c('org::allbinary::game::physics::friction::FrictionData').getFrictionDenominator_0() - $groundFriction);
        self;
    }
    method getRoadFrictionNominator_0() {
        return $!jf_ROAD_FRICTION_NOMINATOR;
    }
    method getGroundFrictionNominator_0() {
        return $!jf_GROUND_FRICTION_NOMINATOR;
    }
}


JR.register('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackFrictionProperties', org::allbinary::media::graphics::geography::map::racetrack::RaceTrackFrictionProperties);

