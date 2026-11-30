# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory;
my $jci_RaceTrackGeographicMapCellTypeFactory;
my $jsf_RaceTrackGeographicMapCellTypeFactory__instanceC = Any;

class org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellTypeFactory is org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory {
    has $.jf_EMPTY_CELL_TYPE is rw = Any;
    has $.jf_EASY_CELL_TYPE is rw = Any;
    has $.jf_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE is rw = Any;
    has $.jf_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE is rw = Any;
    has $.jf_TOP_LEFT_TURN_ROAD_CELL_TYPE is rw = Any;
    has $.jf_TOP_RIGHT_TURN_ROAD_CELL_TYPE is rw = Any;
    has $.jf_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE is rw = Any;
    has $.jf_VERTICAL_STRAIGHT_ROAD_CELL_TYPE is rw = Any;
    has $.jf_START_LINE_ROAD_CELL_TYPE is rw = Any;
    has $.jf_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE is rw = Any;
    has $.jf_FINISH_LINE_ROAD_CELL_TYPE is rw = Any;

    submethod TWEAK() { $jci_RaceTrackGeographicMapCellTypeFactory or org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellTypeFactory.jclinit; }

    method jclinit() {
        return if $jci_RaceTrackGeographicMapCellTypeFactory;
        $jci_RaceTrackGeographicMapCellTypeFactory = True;
        org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory.jclinit;
        $jsf_RaceTrackGeographicMapCellTypeFactory__instanceC = JR.c('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellTypeFactory').new.jinit_RaceTrackGeographicMapCellTypeFactory_0();
    }
    method jsget_instanceC() is rw { $jci_RaceTrackGeographicMapCellTypeFactory or org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellTypeFactory.jclinit; $jsf_RaceTrackGeographicMapCellTypeFactory__instanceC }

    method initFields_RaceTrackGeographicMapCellTypeFactory() {
        $!jf_EMPTY_CELL_TYPE = JR.c('org::allbinary::media::graphics::geography::map::GeographicMapCellType').new.jinit_GeographicMapCellType_2(0, JR.i32(-1));
        $!jf_EASY_CELL_TYPE = $!jf_EMPTY_CELL_TYPE;
        $!jf_FINISH_LINE_ROAD_CELL_TYPE = JR.c('org::allbinary::media::graphics::geography::map::GeographicMapCellType').jsget_NULL_GEOGRAPHIC_MAP_CELL_TYPE;
        self;
    }
    method getInstance_0() {
        $jci_RaceTrackGeographicMapCellTypeFactory or org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellTypeFactory.jclinit;
        return $jsf_RaceTrackGeographicMapCellTypeFactory__instanceC;
    }
    method jinit_RaceTrackGeographicMapCellTypeFactory_0() {
        self.jinit_GeographicMapCellTypeFactory_0();
        self.initFields_RaceTrackGeographicMapCellTypeFactory();
        my $raceTrackGeographicMapCellTypes = JR.c('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellTypes').getInstance_0();
        $!jf_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = $raceTrackGeographicMapCellTypes.jf_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE;
        $!jf_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = $raceTrackGeographicMapCellTypes.jf_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE;
        $!jf_TOP_LEFT_TURN_ROAD_CELL_TYPE = $raceTrackGeographicMapCellTypes.jf_TOP_LEFT_TURN_ROAD_CELL_TYPE;
        $!jf_TOP_RIGHT_TURN_ROAD_CELL_TYPE = $raceTrackGeographicMapCellTypes.jf_TOP_RIGHT_TURN_ROAD_CELL_TYPE;
        $!jf_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = $raceTrackGeographicMapCellTypes.jf_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE;
        $!jf_VERTICAL_STRAIGHT_ROAD_CELL_TYPE = $raceTrackGeographicMapCellTypes.jf_VERTICAL_STRAIGHT_ROAD_CELL_TYPE;
        $!jf_START_LINE_ROAD_CELL_TYPE = $raceTrackGeographicMapCellTypes.jf_START_LINE_ROAD_CELL_TYPE;
        $!jf_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = $raceTrackGeographicMapCellTypes.jf_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE;
        self;
    }
    method getStartType_0() {
        return $!jf_START_LINE_ROAD_CELL_TYPE.getType_0();
    }
    method getEndType_0() {
        return $!jf_FINISH_LINE_ROAD_CELL_TYPE.getType_0();
    }
    method getEmptyType_0() {
        return $!jf_EMPTY_CELL_TYPE.getType_0();
    }
    method isPath_1($cellType is copy) {
        if (((!JR.same($cellType, $!jf_EMPTY_CELL_TYPE)) && (!JR.same($cellType, $!jf_EASY_CELL_TYPE)))) {
            return True;
        }
        return False;
    }
}


JR.register('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellTypeFactory', org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellTypeFactory);

