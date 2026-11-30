# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
my $jci_RaceTrackInfo;

class org::allbinary::media::graphics::geography::map::racetrack::RaceTrackInfo is java::lang::Object {
    has $.jf_id is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_raceTrackFrictionProperties is rw = Any;
    has $.jf_foregroundBasicColor is rw = Any;
    has $.jf_backgroundBasicColor is rw = Any;
    has $.jf_qualifyTime is rw = 0;
    has $.jf_worstContinuePosition is rw = 0;
    has $.jf_totalLaps is rw = 0;

    submethod TWEAK() { $jci_RaceTrackInfo or org::allbinary::media::graphics::geography::map::racetrack::RaceTrackInfo.jclinit; }

    method jclinit() {
        return if $jci_RaceTrackInfo;
        $jci_RaceTrackInfo = True;
    }

    method initFields_RaceTrackInfo() {
        self;
    }
    method jinit_RaceTrackInfo_8($id is copy, $name is copy, $raceTrackFrictionProperties is copy, $foregroundBasicColor is copy, $backgroundBasicColor is copy, $qualifyTime is copy, $worstContinuePosition is copy, $totalLaps is copy) {
        self.jinit_Object_0();
        self.initFields_RaceTrackInfo();
        $!jf_id = $id;
        $!jf_name = $name;
        $!jf_raceTrackFrictionProperties = $raceTrackFrictionProperties;
        $!jf_backgroundBasicColor = $backgroundBasicColor;
        $!jf_foregroundBasicColor = $foregroundBasicColor;
        $!jf_qualifyTime = $qualifyTime;
        $!jf_worstContinuePosition = $worstContinuePosition;
        $!jf_totalLaps = $totalLaps;
        self;
    }
    method getId_0() {
        return $!jf_id;
    }
    method setId_1($id is copy) {
        $!jf_id = $id;
    }
    method getName_0() {
        return $!jf_name;
    }
    method setName_1($name is copy) {
        $!jf_name = $name;
    }
    method getQualifyTime_0() {
        return $!jf_qualifyTime;
    }
    method setQualifyTime_1($qualifyTime is copy) {
        $!jf_qualifyTime = $qualifyTime;
    }
    method getWorstContinuePosition_0() {
        return $!jf_worstContinuePosition;
    }
    method setWorstContinuePosition_1($worstContinuePosition is copy) {
        $!jf_worstContinuePosition = $worstContinuePosition;
    }
    method getTotalLaps_0() {
        return $!jf_totalLaps;
    }
    method setTotalLaps_1($totalLaps is copy) {
        $!jf_totalLaps = $totalLaps;
    }
    method getForegroundBasicColor_0() {
        return $!jf_foregroundBasicColor;
    }
    method setForegroundBasicColor_1($foregroundBasicColor is copy) {
        $!jf_foregroundBasicColor = $foregroundBasicColor;
    }
    method getBackgroundBasicColor_0() {
        return $!jf_backgroundBasicColor;
    }
    method setBackgroundBasicColor_1($backgroundBasicColor is copy) {
        $!jf_backgroundBasicColor = $backgroundBasicColor;
    }
    method getRaceTrackFrictionProperties_0() {
        return $!jf_raceTrackFrictionProperties;
    }
    method setRaceTrackFrictionProperties_1($raceTrackFrictionProperties is copy) {
        $!jf_raceTrackFrictionProperties = $raceTrackFrictionProperties;
    }
}


JR.register('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackInfo', org::allbinary::media::graphics::geography::map::racetrack::RaceTrackInfo);

