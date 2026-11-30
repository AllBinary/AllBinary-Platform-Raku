# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellTypeFactory;
my $jci_EmptyRaceRaceTrackGeographicMapCellTypeFactory;
my $jsf_EmptyRaceRaceTrackGeographicMapCellTypeFactory__instanceC = Any;

class org::allbinary::media::graphics::geography::map::racetrack::EmptyRaceRaceTrackGeographicMapCellTypeFactory is org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellTypeFactory {

    submethod TWEAK() { $jci_EmptyRaceRaceTrackGeographicMapCellTypeFactory or org::allbinary::media::graphics::geography::map::racetrack::EmptyRaceRaceTrackGeographicMapCellTypeFactory.jclinit; }

    method jclinit() {
        return if $jci_EmptyRaceRaceTrackGeographicMapCellTypeFactory;
        $jci_EmptyRaceRaceTrackGeographicMapCellTypeFactory = True;
        org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellTypeFactory.jclinit;
        $jsf_EmptyRaceRaceTrackGeographicMapCellTypeFactory__instanceC = JR.c('org::allbinary::media::graphics::geography::map::racetrack::EmptyRaceRaceTrackGeographicMapCellTypeFactory').new.jinit_EmptyRaceRaceTrackGeographicMapCellTypeFactory_0();
    }
    method jsget_instanceC() is rw { $jci_EmptyRaceRaceTrackGeographicMapCellTypeFactory or org::allbinary::media::graphics::geography::map::racetrack::EmptyRaceRaceTrackGeographicMapCellTypeFactory.jclinit; $jsf_EmptyRaceRaceTrackGeographicMapCellTypeFactory__instanceC }

    method initFields_EmptyRaceRaceTrackGeographicMapCellTypeFactory() {
        self;
    }
    method getInstance_0() {
        $jci_EmptyRaceRaceTrackGeographicMapCellTypeFactory or org::allbinary::media::graphics::geography::map::racetrack::EmptyRaceRaceTrackGeographicMapCellTypeFactory.jclinit;
        return $jsf_EmptyRaceRaceTrackGeographicMapCellTypeFactory__instanceC;
    }
    method jinit_EmptyRaceRaceTrackGeographicMapCellTypeFactory_0() {
        self.jinit_RaceTrackGeographicMapCellTypeFactory_0();
        self.initFields_EmptyRaceRaceTrackGeographicMapCellTypeFactory();
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self.jf_EMPTY_CELL_TYPE = JR.c('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType').new.jinit_RaceTrackGeographicMapCellType_4($commonStrings.jf_EMPTY, 0, JR.c('org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoData').getInstance_0().jf_MAX_NODE_COST, 1);
        self.jf_EASY_CELL_TYPE = JR.c('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType').new.jinit_RaceTrackGeographicMapCellType_4('Easy', 19, 1, 0);
        self.jf_FINISH_LINE_ROAD_CELL_TYPE = self.jf_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE;
        self;
    }
}


JR.register('org::allbinary::media::graphics::geography::map::racetrack::EmptyRaceRaceTrackGeographicMapCellTypeFactory', org::allbinary::media::graphics::geography::map::racetrack::EmptyRaceRaceTrackGeographicMapCellTypeFactory);

