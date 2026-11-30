# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellTypeFactory;
my $jci_NormalRaceTrackGeographicMapCellTypeFactory;
my $jsf_NormalRaceTrackGeographicMapCellTypeFactory__instanceC = Any;

class org::allbinary::media::graphics::geography::map::racetrack::NormalRaceTrackGeographicMapCellTypeFactory is org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellTypeFactory {

    submethod TWEAK() { $jci_NormalRaceTrackGeographicMapCellTypeFactory or org::allbinary::media::graphics::geography::map::racetrack::NormalRaceTrackGeographicMapCellTypeFactory.jclinit; }

    method jclinit() {
        return if $jci_NormalRaceTrackGeographicMapCellTypeFactory;
        $jci_NormalRaceTrackGeographicMapCellTypeFactory = True;
        org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellTypeFactory.jclinit;
        $jsf_NormalRaceTrackGeographicMapCellTypeFactory__instanceC = JR.c('org::allbinary::media::graphics::geography::map::racetrack::NormalRaceTrackGeographicMapCellTypeFactory').new.jinit_NormalRaceTrackGeographicMapCellTypeFactory_0();
    }
    method jsget_instanceC() is rw { $jci_NormalRaceTrackGeographicMapCellTypeFactory or org::allbinary::media::graphics::geography::map::racetrack::NormalRaceTrackGeographicMapCellTypeFactory.jclinit; $jsf_NormalRaceTrackGeographicMapCellTypeFactory__instanceC }

    method initFields_NormalRaceTrackGeographicMapCellTypeFactory() {
        self;
    }
    method getInstance_0() {
        $jci_NormalRaceTrackGeographicMapCellTypeFactory or org::allbinary::media::graphics::geography::map::racetrack::NormalRaceTrackGeographicMapCellTypeFactory.jclinit;
        return $jsf_NormalRaceTrackGeographicMapCellTypeFactory__instanceC;
    }
    method jinit_NormalRaceTrackGeographicMapCellTypeFactory_0() {
        self.jinit_RaceTrackGeographicMapCellTypeFactory_0();
        self.initFields_NormalRaceTrackGeographicMapCellTypeFactory();
        self.jf_EMPTY_CELL_TYPE = JR.c('org::allbinary::media::graphics::geography::map::racetrack::EmptyRaceRaceTrackGeographicMapCellTypeFactory').getInstance_0().jf_EMPTY_CELL_TYPE;
        self.jf_EASY_CELL_TYPE = self.jf_EMPTY_CELL_TYPE;
        self.jf_FINISH_LINE_ROAD_CELL_TYPE = self.jf_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE;
        self;
    }
}


JR.register('org::allbinary::media::graphics::geography::map::racetrack::NormalRaceTrackGeographicMapCellTypeFactory', org::allbinary::media::graphics::geography::map::racetrack::NormalRaceTrackGeographicMapCellTypeFactory);

