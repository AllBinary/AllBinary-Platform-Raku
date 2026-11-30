# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
my $jci_RaceTrackGeographicMapCellTypes;
my $jsf_RaceTrackGeographicMapCellTypes__instance = Any;

class org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellTypes is java::lang::Object {
    has $.jf_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE is rw = Any;
    has $.jf_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE is rw = Any;
    has $.jf_TOP_LEFT_TURN_ROAD_CELL_TYPE is rw = Any;
    has $.jf_TOP_RIGHT_TURN_ROAD_CELL_TYPE is rw = Any;
    has $.jf_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE is rw = Any;
    has $.jf_VERTICAL_STRAIGHT_ROAD_CELL_TYPE is rw = Any;
    has $.jf_START_LINE_ROAD_CELL_TYPE is rw = Any;
    has $.jf_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE is rw = Any;

    submethod TWEAK() { $jci_RaceTrackGeographicMapCellTypes or org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellTypes.jclinit; }

    method jclinit() {
        return if $jci_RaceTrackGeographicMapCellTypes;
        $jci_RaceTrackGeographicMapCellTypes = True;
        $jsf_RaceTrackGeographicMapCellTypes__instance = JR.c('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellTypes').new.jinit_RaceTrackGeographicMapCellTypes_0();
    }
    method jsget_instance() is rw { $jci_RaceTrackGeographicMapCellTypes or org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellTypes.jclinit; $jsf_RaceTrackGeographicMapCellTypes__instance }

    method initFields_RaceTrackGeographicMapCellTypes() {
        self;
    }
    method getInstance_0() {
        $jci_RaceTrackGeographicMapCellTypes or org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellTypes.jclinit;
        return $jsf_RaceTrackGeographicMapCellTypes__instance;
    }
    method jinit_RaceTrackGeographicMapCellTypes_0() {
        self.jinit_Object_0();
        self.initFields_RaceTrackGeographicMapCellTypes();
        $!jf_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = JR.c('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType').new.jinit_RaceTrackGeographicMapCellType_4('Bottom Left Turn', 1, 1, 0);
        $!jf_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = JR.c('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType').new.jinit_RaceTrackGeographicMapCellType_4('Bottom Right Turn', 2, 1, 0);
        $!jf_TOP_LEFT_TURN_ROAD_CELL_TYPE = JR.c('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType').new.jinit_RaceTrackGeographicMapCellType_4('Top Left Turn', 3, 1, 0);
        $!jf_TOP_RIGHT_TURN_ROAD_CELL_TYPE = JR.c('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType').new.jinit_RaceTrackGeographicMapCellType_4('Top Right Turne', 4, 1, 0);
        $!jf_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = JR.c('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType').new.jinit_RaceTrackGeographicMapCellType_4('Horizontal Straight', 5, 1, 0);
        $!jf_VERTICAL_STRAIGHT_ROAD_CELL_TYPE = JR.c('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType').new.jinit_RaceTrackGeographicMapCellType_4('Vertical Straight', 6, 1, 0);
        $!jf_START_LINE_ROAD_CELL_TYPE = JR.c('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType').new.jinit_RaceTrackGeographicMapCellType_4('Start Line', 7, 1, 0);
        $!jf_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = JR.c('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType').new.jinit_RaceTrackGeographicMapCellType_4('Finish Line', 8, 1, 0);
        self;
    }
}


JR.register('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellTypes', org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellTypes);

