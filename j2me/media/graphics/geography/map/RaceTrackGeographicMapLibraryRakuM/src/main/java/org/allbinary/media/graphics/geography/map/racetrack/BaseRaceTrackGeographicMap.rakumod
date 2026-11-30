# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::BasicGeographicMap;
need org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapInterface;
my $jci_BaseRaceTrackGeographicMap;

class org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap is org::allbinary::media::graphics::geography::map::BasicGeographicMap does org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_raceTrackInfo is rw = Any;
    has $.jf_raceTrackData is rw = Any;
    has $.jf_miniGeographicMap is rw = Any;

    submethod TWEAK() { $jci_BaseRaceTrackGeographicMap or org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap.jclinit; }

    method jclinit() {
        return if $jci_BaseRaceTrackGeographicMap;
        $jci_BaseRaceTrackGeographicMap = True;
        org::allbinary::media::graphics::geography::map::BasicGeographicMap.jclinit;
    }

    method initFields_BaseRaceTrackGeographicMap() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_BaseRaceTrackGeographicMap_7($raceTrackInfo is copy, $raceTrackData is copy, $tiledLayer is copy, $miniGeographicMap is copy, $geographicMapCellPositionFactoryInterface is copy, $geographicMapCellPositionBaseFactory is copy, $geographicMapCellTypeFactory is copy) {
        self.jinit_BasicGeographicMap_9($raceTrackInfo.getId_0(), $raceTrackInfo.getName_0(), $raceTrackData.getCellTypeIdToGeographicMapCellTypeArray_0(), $tiledLayer, $raceTrackInfo.getForegroundBasicColor_0(), $raceTrackInfo.getBackgroundBasicColor_0(), $geographicMapCellPositionFactoryInterface, $geographicMapCellPositionBaseFactory, $geographicMapCellTypeFactory);
        self.initFields_BaseRaceTrackGeographicMap();
        $!jf_raceTrackInfo = $raceTrackInfo;
        $!jf_raceTrackData = $raceTrackData;
        $!jf_miniGeographicMap = $miniGeographicMap;
        my $miniTiledLayer = $!jf_miniGeographicMap.getAllBinaryTiledLayer_0();
        if (($miniTiledLayer.getColumns_0() != self.getGeographicMapCellPositionFactory_0().getColumns_0())) {
            my $error = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('RaceTrackMap has incorrect Mini Map columns: ').appendint_1($miniTiledLayer.getColumns_0()).append_1(' != ').appendint_1(self.getGeographicMapCellPositionFactory_0().getColumns_0()).toString_0();
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.putF_3($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_CONSTRUCTOR);
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($error));
        }
        if (($miniTiledLayer.getRows_0() != self.getGeographicMapCellPositionFactory_0().getRows_0())) {
            my $error = 'RaceTrackMap has incorrect Mini Map rows';
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.putF_3($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_CONSTRUCTOR);
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($error));
        }
        self;
    }
    method getRaceTrackInfo_0() {
        return $!jf_raceTrackInfo;
    }
    method setRaceTrackInfo_1($aRaceTrackInfo is copy) {
        $!jf_raceTrackInfo = $aRaceTrackInfo;
    }
    method setMiniBasicGeographicMap_1($miniBasicGeographicMap is copy) {
        $!jf_miniGeographicMap = $miniBasicGeographicMap;
    }
    method getMiniBasicGeographicMap_0() {
        return $!jf_miniGeographicMap;
    }
    method getRaceTrackData_0() {
        return $!jf_raceTrackData;
    }
    method setRaceTrackData_1($raceTrackData is copy) {
        $!jf_raceTrackData = $raceTrackData;
    }
    method getId_0() {
        return self.org::allbinary::media::graphics::geography::map::BasicGeographicMap::getId_0();
    }
    method getName_0() {
        return self.org::allbinary::media::graphics::geography::map::BasicGeographicMap::getName_0();
    }
    method reset_0() {
        self.org::allbinary::media::graphics::geography::map::BasicGeographicMap::reset_0();
    }
    method getAllBinaryTiledLayer_0() {
        return self.org::allbinary::media::graphics::geography::map::BasicGeographicMap::getAllBinaryTiledLayer_0();
    }
    method getCellTypeFromMapCellTypeInt_1($cellTypeId is copy) {
        return self.org::allbinary::media::graphics::geography::map::BasicGeographicMap::getCellTypeFromMapCellTypeInt_1($cellTypeId);
    }
    method getCellTypeAt_1($cellPosition is copy) {
        return self.org::allbinary::media::graphics::geography::map::BasicGeographicMap::getCellTypeAt_1($cellPosition);
    }
    method getForegroundBasicColor_0() {
        return self.org::allbinary::media::graphics::geography::map::BasicGeographicMap::getForegroundBasicColor_0();
    }
    method getBackgroundBasicColor_0() {
        return self.org::allbinary::media::graphics::geography::map::BasicGeographicMap::getBackgroundBasicColor_0();
    }
}


JR.register('org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap', org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap);

