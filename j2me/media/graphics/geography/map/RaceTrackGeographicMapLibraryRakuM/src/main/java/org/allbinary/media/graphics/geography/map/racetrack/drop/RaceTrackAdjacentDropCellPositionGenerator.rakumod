# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack.drop
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackDropCellPositionGenerator;
my $jci_RaceTrackAdjacentDropCellPositionGenerator;
my $jsf_RaceTrackAdjacentDropCellPositionGenerator__SINGLETON = Any;

class org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackAdjacentDropCellPositionGenerator is org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackDropCellPositionGenerator {
    has $.jf_layerCoveringCellPositionsUtil is rw = Any;
    has $.jf_groupCommonFactory is rw = Any;
    has $.jf_surroundingCellPositions is rw = Any;
    has $.jf_hashtable is rw = Any;
    has $.jf_geographicMapDirectionUtil is rw = Any;

    submethod TWEAK() { $jci_RaceTrackAdjacentDropCellPositionGenerator or org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackAdjacentDropCellPositionGenerator.jclinit; }

    method jclinit() {
        return if $jci_RaceTrackAdjacentDropCellPositionGenerator;
        $jci_RaceTrackAdjacentDropCellPositionGenerator = True;
        org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackDropCellPositionGenerator.jclinit;
        $jsf_RaceTrackAdjacentDropCellPositionGenerator__SINGLETON = JR.c('org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackAdjacentDropCellPositionGenerator').new.jinit_RaceTrackAdjacentDropCellPositionGenerator_0();
    }
    method jsget_SINGLETON() is rw { $jci_RaceTrackAdjacentDropCellPositionGenerator or org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackAdjacentDropCellPositionGenerator.jclinit; $jsf_RaceTrackAdjacentDropCellPositionGenerator__SINGLETON }

    method initFields_RaceTrackAdjacentDropCellPositionGenerator() {
        $!jf_layerCoveringCellPositionsUtil = JR.c('org::allbinary::game::layer::geographic::map::LayerCoveringCellPositionsUtil').getInstance_0();
        $!jf_groupCommonFactory = JR.c('org::allbinary::game::identification::GroupCommonFactory').getInstance_0();
        $!jf_surroundingCellPositions = JR.newArray(4, Any);
        $!jf_hashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
        $!jf_geographicMapDirectionUtil = JR.c('org::allbinary::media::graphics::geography::map::GeographicMapDirectionUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_RaceTrackAdjacentDropCellPositionGenerator or org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackAdjacentDropCellPositionGenerator.jclinit;
        return $jsf_RaceTrackAdjacentDropCellPositionGenerator__SINGLETON;
    }
    method jinit_RaceTrackAdjacentDropCellPositionGenerator_0() {
        self.jinit_RaceTrackDropCellPositionGenerator_0();
        self.initFields_RaceTrackAdjacentDropCellPositionGenerator();
        self;
    }
    method getFirstNonRoadAdjacentCellPosition_2($column is copy, $row is copy) {
        my $nonRoadGeographicMapCellPosition = JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        my $geographicMapCellPositionFactory = self.jf_raceTrackGeographicMap.getGeographicMapCellPositionFactory_0();
        $!jf_surroundingCellPositions[0] = $geographicMapCellPositionFactory.getAt_2($column, JR.i32($row - 1));
        $!jf_surroundingCellPositions[1] = $geographicMapCellPositionFactory.getAt_2($column, JR.i32($row + 1));
        $!jf_surroundingCellPositions[2] = $geographicMapCellPositionFactory.getAt_2(JR.i32($column - 1), $row);
        $!jf_surroundingCellPositions[3] = $geographicMapCellPositionFactory.getAt_2(JR.i32($column + 1), $row);
        my $baseRaceTrackGeographicMap = self.jf_raceTrackGeographicMap;
        my $raceTrackGeographicMapCellTypeFactory = $baseRaceTrackGeographicMap.getGeographicMapCellTypeFactory_0();
        my $geographicMapCellPosition = Any;
        my $raceTrackGeographicMapCellType = Any;
        {
            my $index = $!jf_surroundingCellPositions.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $geographicMapCellPosition = $!jf_surroundingCellPositions[$index];
            $raceTrackGeographicMapCellType = self.jf_raceTrackGeographicMap.getCellTypeAt_1($geographicMapCellPosition);
            if ((!$raceTrackGeographicMapCellTypeFactory.isPath_1($raceTrackGeographicMapCellType))) {
                $nonRoadGeographicMapCellPosition = $geographicMapCellPosition;
                last;
            }
        }
        }
        return $nonRoadGeographicMapCellPosition;
    }
    method update_2($allBinaryGameLayerManager is copy, $geographicMapInterface is copy) {
        $!jf_hashtable.put_2(JR.c('org::allbinary::game::layer::AllBinaryGameLayerManager').jsget_ID, $allBinaryGameLayerManager);
        self.org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackDropCellPositionGenerator::update_2($allBinaryGameLayerManager, $geographicMapInterface);
    }
    method drop_2($allBinaryLayerManager is copy, $index is copy) {
        my $geographicMapCellPosition = self.jf_list.get_1($index);
        my $randomGeographicMapCellPosition = self.getFirstNonRoadAdjacentCellPosition_2($geographicMapCellPosition.getColumn_0(), $geographicMapCellPosition.getRow_0());
        if ((!($randomGeographicMapCellPosition).defined)) {
            return;
        }
        my $dropCellPositionHistory = JR.c('org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory').getInstance_0();
        if ((!$dropCellPositionHistory.isCellPositionWithDrop_1($geographicMapCellPosition))) {
            my $direction = $!jf_geographicMapDirectionUtil.getDirectionFromCellPositionToAdjacentCellPosition_2($randomGeographicMapCellPosition, $geographicMapCellPosition);
            my $objectCanBeNull = $!jf_hashtable.get_1($!jf_groupCommonFactory.jf_ID);
            if ((($objectCanBeNull).defined)) {
            } else {
                $!jf_hashtable.put_2($!jf_groupCommonFactory.jf_ID, JR.c('org::allbinary::game::identification::BasicGroupFactory').getInstance_0().jf_NONE_ARRAY);
            }
            $!jf_hashtable.put_2(JR.c('org::allbinary::direction::DirectionFactory').getInstance_0().jf_NAME, $direction);
            my $point = $randomGeographicMapCellPosition.getPoint_0();
            my $x = $point.getX_0();
            my $y = $point.getY_0();
            my $z = $point.getZ_0();
            my $layerInterface = JR.c('org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackAdjacentDropLayerFactory').getInstance_0().getRandomInstance_0().getNextInstance_4($!jf_hashtable, $x, $y, $z);
            my $baseRaceTrackGeographicMap = self.jf_raceTrackGeographicMap;
            my $list = $!jf_layerCoveringCellPositionsUtil.getAll_4($baseRaceTrackGeographicMap, $randomGeographicMapCellPosition, $layerInterface, JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0());
            if ($dropCellPositionHistory.anyCellPositionWithDrop_1($list)) {
                return;
            }
            my $geographicMapCellType = Any;
            {
                my $index2 = $list.size_0();
                loop (; (JR.inc('INT', $index2, -1) >= 0); ) {
                $geographicMapCellType = self.jf_raceTrackGeographicMap.getCellTypeAt_1($list.get_1($index2));
                if (self.jf_raceTrackGeographicMapCellTypeFactory.isPath_1($geographicMapCellType)) {
                    return;
                }
            }
            }
            $dropCellPositionHistory.addAll_2($list, $layerInterface);
            $allBinaryLayerManager.append_1($layerInterface);
        }
    }
}


JR.register('org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackAdjacentDropCellPositionGenerator', org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackAdjacentDropCellPositionGenerator);

