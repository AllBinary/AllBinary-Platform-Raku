# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellTypeFactory;
my $jci_CloseLoopRaceTrackGeographicMapCellTypeFactory;
my $jsf_CloseLoopRaceTrackGeographicMapCellTypeFactory__instanceC = Any;

class org::allbinary::media::graphics::geography::map::racetrack::CloseLoopRaceTrackGeographicMapCellTypeFactory is org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellTypeFactory {

    submethod TWEAK() { $jci_CloseLoopRaceTrackGeographicMapCellTypeFactory or org::allbinary::media::graphics::geography::map::racetrack::CloseLoopRaceTrackGeographicMapCellTypeFactory.jclinit; }

    method jclinit() {
        return if $jci_CloseLoopRaceTrackGeographicMapCellTypeFactory;
        $jci_CloseLoopRaceTrackGeographicMapCellTypeFactory = True;
        org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellTypeFactory.jclinit;
        $jsf_CloseLoopRaceTrackGeographicMapCellTypeFactory__instanceC = JR.c('org::allbinary::media::graphics::geography::map::racetrack::CloseLoopRaceTrackGeographicMapCellTypeFactory').new.jinit_CloseLoopRaceTrackGeographicMapCellTypeFactory_0();
    }
    method jsget_instanceC() is rw { $jci_CloseLoopRaceTrackGeographicMapCellTypeFactory or org::allbinary::media::graphics::geography::map::racetrack::CloseLoopRaceTrackGeographicMapCellTypeFactory.jclinit; $jsf_CloseLoopRaceTrackGeographicMapCellTypeFactory__instanceC }

    method initFields_CloseLoopRaceTrackGeographicMapCellTypeFactory() {
        self;
    }
    method getInstance_0() {
        $jci_CloseLoopRaceTrackGeographicMapCellTypeFactory or org::allbinary::media::graphics::geography::map::racetrack::CloseLoopRaceTrackGeographicMapCellTypeFactory.jclinit;
        return $jsf_CloseLoopRaceTrackGeographicMapCellTypeFactory__instanceC;
    }
    method jinit_CloseLoopRaceTrackGeographicMapCellTypeFactory_0() {
        self.jinit_RaceTrackGeographicMapCellTypeFactory_0();
        self.initFields_CloseLoopRaceTrackGeographicMapCellTypeFactory();
        self.jf_EMPTY_CELL_TYPE = JR.c('org::allbinary::media::graphics::geography::map::racetrack::EmptyRaceRaceTrackGeographicMapCellTypeFactory').getInstance_0().jf_EMPTY_CELL_TYPE;
        self.jf_EASY_CELL_TYPE = self.jf_EMPTY_CELL_TYPE;
        self.jf_FINISH_LINE_ROAD_CELL_TYPE = self.jf_START_LINE_ROAD_CELL_TYPE;
        self;
    }
}


JR.register('org::allbinary::media::graphics::geography::map::racetrack::CloseLoopRaceTrackGeographicMapCellTypeFactory', org::allbinary::media::graphics::geography::map::racetrack::CloseLoopRaceTrackGeographicMapCellTypeFactory);

