# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapInterface;
my $jci_NullRaceTrackGeographicMap;
my $jsf_NullRaceTrackGeographicMap__NULL_RACE_TRACK_GEOGRAPHIC_MAP = Any;

class org::allbinary::media::graphics::geography::map::racetrack::NullRaceTrackGeographicMap is java::lang::Object does org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapInterface {

    submethod TWEAK() { $jci_NullRaceTrackGeographicMap or org::allbinary::media::graphics::geography::map::racetrack::NullRaceTrackGeographicMap.jclinit; }

    method jclinit() {
        return if $jci_NullRaceTrackGeographicMap;
        $jci_NullRaceTrackGeographicMap = True;
        $jsf_NullRaceTrackGeographicMap__NULL_RACE_TRACK_GEOGRAPHIC_MAP = JR.c('org::allbinary::media::graphics::geography::map::racetrack::NullRaceTrackGeographicMap').new.jinit_NullRaceTrackGeographicMap_0();
    }
    method jsget_NULL_RACE_TRACK_GEOGRAPHIC_MAP() is rw { $jci_NullRaceTrackGeographicMap or org::allbinary::media::graphics::geography::map::racetrack::NullRaceTrackGeographicMap.jclinit; $jsf_NullRaceTrackGeographicMap__NULL_RACE_TRACK_GEOGRAPHIC_MAP }

    method initFields_NullRaceTrackGeographicMap() {
        self;
    }

    method jinit_NullRaceTrackGeographicMap_0() {
        self.jinit_Object_0();
        self.initFields_NullRaceTrackGeographicMap();
        self;
    }
    method getId_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getName_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method reset_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getAllBinaryTiledLayer_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getCellPositionsAt_3($layer is copy, $currentCellPositionArray is copy, $cellPositionArray is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getCellPositionAtXY_2($x is copy, $y is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getCellPositionAtXYNoThrow_2($x is copy, $y is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getCellTypeFromMapCellTypeInt_1($cellTypeId is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getCellTypeAtXY_2($x is copy, $y is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getCellTypeAt_1($geographicMapCellPosition is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getGeographicMapCellPositionFactory_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getGeographicMapCellPositionFactoryInterface_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getForegroundBasicColor_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getBackgroundBasicColor_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getRaceTrackInfo_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method setRaceTrackInfo_1($aRaceTrackInfo is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getRaceTrackData_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method setRaceTrackData_1($raceTrackData is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::media::graphics::geography::map::racetrack::NullRaceTrackGeographicMap', org::allbinary::media::graphics::geography::map::racetrack::NullRaceTrackGeographicMap);

