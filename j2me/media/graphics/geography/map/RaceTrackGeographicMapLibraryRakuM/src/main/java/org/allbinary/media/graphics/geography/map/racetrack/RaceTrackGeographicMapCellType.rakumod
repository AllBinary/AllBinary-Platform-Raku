# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::GeographicMapCellType;
my $jci_RaceTrackGeographicMapCellType;

class org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType is org::allbinary::media::graphics::geography::map::GeographicMapCellType {
    has $.jf_name is rw = Any;
    has $.jf_travelCost is rw = 0;

    submethod TWEAK() { $jci_RaceTrackGeographicMapCellType or org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType.jclinit; }

    method jclinit() {
        return if $jci_RaceTrackGeographicMapCellType;
        $jci_RaceTrackGeographicMapCellType = True;
        org::allbinary::media::graphics::geography::map::GeographicMapCellType.jclinit;
    }

    method initFields_RaceTrackGeographicMapCellType() {
        self;
    }
    method jinit_RaceTrackGeographicMapCellType_4($name is copy, $type is copy, $travelCost is copy, $reset is copy) {
        self.jinit_GeographicMapCellType_2($type, $reset);
        self.initFields_RaceTrackGeographicMapCellType();
        $!jf_name = $name;
        $!jf_travelCost = $travelCost;
        self;
    }
    method getTravelCost_0() {
        return $!jf_travelCost;
    }
}


JR.register('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType', org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType);

