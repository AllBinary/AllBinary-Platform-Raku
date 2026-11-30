# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack.drop
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::drop::BaseDropCellPositionGenerator;
my $jci_RaceTrackDropCellPositionGenerator;

class org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackDropCellPositionGenerator is org::allbinary::media::graphics::geography::map::drop::BaseDropCellPositionGenerator {
    has $.jf_list is rw = Any;
    has $.jf_timeDelayHelper is rw = Any;
    has $.jf_STRAIGHTAWAY is rw = 0;
    has $.jf_raceTrackGeographicMap is rw = Any;
    has $.jf_raceTrackGeographicMapCellTypeFactory is rw = Any;
    has $.jf_basicArrayListUtil is rw = Any;

    submethod TWEAK() { $jci_RaceTrackDropCellPositionGenerator or org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackDropCellPositionGenerator.jclinit; }

    method jclinit() {
        return if $jci_RaceTrackDropCellPositionGenerator;
        $jci_RaceTrackDropCellPositionGenerator = True;
        org::allbinary::media::graphics::geography::map::drop::BaseDropCellPositionGenerator.jclinit;
    }

    method initFields_RaceTrackDropCellPositionGenerator() {
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_STRAIGHTAWAY = 4;
        $!jf_raceTrackGeographicMap = JR.c('org::allbinary::media::graphics::geography::map::racetrack::NullRaceTrackGeographicMap').jsget_NULL_RACE_TRACK_GEOGRAPHIC_MAP;
        $!jf_raceTrackGeographicMapCellTypeFactory = JR.c('org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory').getInstance_0();
        $!jf_basicArrayListUtil = JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0();
        self;
    }
    method jinit_RaceTrackDropCellPositionGenerator_0() {
        self.jinit_BaseDropCellPositionGenerator_0();
        self.initFields_RaceTrackDropCellPositionGenerator();
        $!jf_timeDelayHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(10000);
        self;
    }
    method init_0() {
        $!jf_list.clear_0();
    }
    method isDropAllowedAt_1($geographicMapCellPosition is copy) {
        my $raceTrackGeographicMapCellType = $!jf_raceTrackGeographicMap.getCellTypeAt_1($geographicMapCellPosition);
        my $raceTrackGeographicMapCellTypeFactory = $!jf_raceTrackGeographicMapCellTypeFactory;
        if (((JR.same($raceTrackGeographicMapCellType, $raceTrackGeographicMapCellTypeFactory.jf_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE)) || (JR.same($raceTrackGeographicMapCellType, $raceTrackGeographicMapCellTypeFactory.jf_VERTICAL_STRAIGHT_ROAD_CELL_TYPE)))) {
            return True;
        }
        return False;
    }
    method update_2($allBinaryGameLayerManager is copy, $geographicMapInterface is copy) {
        self.init_0();
        my $baseRaceTrackGeographicMap = $geographicMapInterface;
        $!jf_raceTrackGeographicMap = $baseRaceTrackGeographicMap;
        $!jf_raceTrackGeographicMapCellTypeFactory = $baseRaceTrackGeographicMap.getGeographicMapCellTypeFactory_0();
        my $roadGeographicMapCellHistory = JR.c('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackRoadsGeographicMapCellHistoryFactory').getInstance_0();
        my $trackedList = $roadGeographicMapCellHistory.getTracked_0();
        my $geographicMapCellPosition = Any;
        my $lastIndex = JR.i32($trackedList.size_0() - 1);
        my $total = 0;
        my $ahead = 0;
        {
            my $index = $lastIndex;
            loop (; ($index > 0); JR.inc('INT', $index, -1)) {
            $geographicMapCellPosition = $trackedList.get_1($index);
            $total = 0;
            $ahead = $index;
            while (self.isDropAllowedAt_1($trackedList.get_1($ahead))) {
                JR.inc('INT', $total, 1);
                if (($total > $!jf_STRAIGHTAWAY)) {
                    $!jf_list.add_1($geographicMapCellPosition);
                    last;
                }
                JR.inc('INT', $ahead, 1);
                if (($ahead > $lastIndex)) {
                    last;
                }
            }
        }
        }
        my $size = $!jf_list.size_0();
        {
            my $index = JR.i32($size - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            self.drop_2($allBinaryGameLayerManager, $index);
        }
        }
    }
    method processTick_1($allBinaryLayerManager is copy) {
        if ($!jf_timeDelayHelper.isTime_1(JR.c('org::allbinary::time::GameTickTimeDelayHelperFactory').getInstance_0().jf_startTime)) {
            my $index = $!jf_basicArrayListUtil.getRandomIndex_1($!jf_list);
            self.drop_2($allBinaryLayerManager, $index);
        }
    }
    method drop_2($allBinaryLayerManager is copy, $index is copy) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_NOT_IMPLEMENTED));
    }
}


JR.register('org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackDropCellPositionGenerator', org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackDropCellPositionGenerator);

