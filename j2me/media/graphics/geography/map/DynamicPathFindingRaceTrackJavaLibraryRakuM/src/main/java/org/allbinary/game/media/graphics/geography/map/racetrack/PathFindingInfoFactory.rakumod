# Generated Code Do Not Modify
# package org.allbinary.game.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::racetrack::BasePathFindingInfoFactory;
my $jci_PathFindingInfoFactory;
my $jsf_PathFindingInfoFactory__instance = Any;

class org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory is org::allbinary::media::graphics::geography::map::racetrack::BasePathFindingInfoFactory {
    has $.jf_MAX_DIRECTIONS is rw = 0;
    has $.jf_pathFindingInfo is rw = Any;
    has $.jf_basicGeographicMapGraph is rw = Any;
    has $.jf_basicGeographicMapPathFinder is rw = Any;
    has $.jf_pathFinderGraphVisitorFactoryInterface is rw = Any;

    submethod TWEAK() { $jci_PathFindingInfoFactory or org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory.jclinit; }

    method jclinit() {
        return if $jci_PathFindingInfoFactory;
        $jci_PathFindingInfoFactory = True;
        org::allbinary::media::graphics::geography::map::racetrack::BasePathFindingInfoFactory.jclinit;
    }
    method jsget_instance() is rw { $jci_PathFindingInfoFactory or org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory.jclinit; $jsf_PathFindingInfoFactory__instance }

    method initFields_PathFindingInfoFactory() {
        $!jf_MAX_DIRECTIONS = 4;
        self;
    }
    method getInstance_0() {
        $jci_PathFindingInfoFactory or org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory.jclinit;
        return $jsf_PathFindingInfoFactory__instance;
    }
    method initMax_1($max is copy) {
        $jci_PathFindingInfoFactory or org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory.jclinit;
        $jsf_PathFindingInfoFactory__instance = JR.c('org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory').new.jinit_PathFindingInfoFactory_2(JR.c('org::allbinary::game::media::graphics::geography::map::racetrack::SimplePathFinderGraphVisitorFactory').new.jinit_SimplePathFinderGraphVisitorFactory_3(1, 1, JR.c('java::lang::Integer').jsget_MAX_VALUE), $max);
    }
    method jinit_PathFindingInfoFactory_2($pathFinderGraphVisitorFactoryInterface is copy, $max is copy) {
        self.jinit_BasePathFindingInfoFactory_0();
        self.initFields_PathFindingInfoFactory();
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3('Using Dynamic Path Finding', self, $commonStrings.jf_GET_INSTANCE);
        $!jf_basicGeographicMapPathFinder = JR.c('org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapPathFinder').new.jinit_BasicGeographicMapPathFinder_1($max);
        $!jf_pathFindingInfo = JR.c('org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo').new.jinit_PathFindingInfo_3(JR.c('org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactory').new.jinit_PathFindingNodeCostInfoFactory_1($max), JR.c('org::allbinary::util::BasicArrayListS').new.jinit_BasicArrayListS_1(1), JR.c('org::allbinary::util::BasicArrayListS').new.jinit_BasicArrayListS_1(1));
        $!jf_basicGeographicMapGraph = JR.c('org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapGraph').new.jinit_BasicGeographicMapGraph_1($!jf_pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface_0());
        $!jf_pathFinderGraphVisitorFactoryInterface = $pathFinderGraphVisitorFactoryInterface;
        self;
    }
    method getInstancePathFindingInfo_2($geographicMapInterface is copy, $mapArray is copy) {
        my $pathFindingInfo = JR.c('org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo').new.jinit_PathFindingInfo_3($!jf_pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface_0(), JR.c('org::allbinary::util::BasicArrayListS').new.jinit_BasicArrayListS_1(1), JR.c('org::allbinary::util::BasicArrayListS').new.jinit_BasicArrayListS_1(1));
        JR.c('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackRoadsGeographicMapCellHistoryFactory').getInstance_0().init_0();
        self.init_3($geographicMapInterface, $pathFindingInfo, $mapArray);
        $!jf_basicGeographicMapPathFinder.init_3($geographicMapInterface, $!jf_basicGeographicMapGraph, $!jf_pathFinderGraphVisitorFactoryInterface.getInstance_1($geographicMapInterface));
        $pathFindingInfo.setPathFinder_1($!jf_basicGeographicMapPathFinder);
        return $pathFindingInfo;
    }
    method init_3($geographicMapInterface is copy, $pathFindingInfo is copy, $mapArray is copy) {
        self.org::allbinary::media::graphics::geography::map::racetrack::BasePathFindingInfoFactory::init_3($geographicMapInterface, $pathFindingInfo, $mapArray);
        self.buildPathFindingNodes_3($geographicMapInterface, $pathFindingInfo, $mapArray);
    }
    method buildPathFindingNodesForCellPosition_4($geographicMapInterface is copy, $pathFindingInfo is copy, $mapArray is copy, $cellPosition is copy) {
        my $geographicMapCellPositionFactory = $geographicMapInterface.getGeographicMapCellPositionFactory_0();
        my $cellTypeId = $mapArray[$cellPosition.getRow_0()][$cellPosition.getColumn_0()];
        my $geographicMapCellType = JR.c('org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory').getInstance_0().get_1($geographicMapInterface.getCellTypeFromMapCellTypeInt_1($cellTypeId));
        my $raceTrackGeographicMapCellType = $geographicMapCellType;
        my $allBinaryTiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0();
        my $pathFindingNodeCostInfoFactoryInterface = $pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface_0();
        my $basicGeographicMapUtil = JR.c('org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil').getInstance_0();
        my $row = 0;
        my $column = 0;
        my $goingToGeographicMapCellPosition = Any;
        my $costFromStart = 0;
        my $costToEnd = 0;
        {
            my $index = 0;
            loop (; ($index < $!jf_MAX_DIRECTIONS); JR.inc('INT', $index, 1)) {
            $row = $basicGeographicMapUtil.getBorderingRow_2($index, $cellPosition);
            $column = $basicGeographicMapUtil.getBorderingColumn_2($index, $cellPosition);
            if ((((($row < $allBinaryTiledLayer.getRows_0()) && ($column < $allBinaryTiledLayer.getColumns_0())) && ($row >= 0)) && ($column >= 0))) {
                $goingToGeographicMapCellPosition = $geographicMapCellPositionFactory.getAt_2($column, $row);
                $costFromStart = $raceTrackGeographicMapCellType.getTravelCost_0();
                $costToEnd = $costFromStart;
                $pathFindingNodeCostInfoFactoryInterface.create_5($geographicMapInterface, $goingToGeographicMapCellPosition, $cellPosition, $costFromStart, $costToEnd);
            }
        }
        }
    }
    method buildPathFindingNodes_3($geographicMapInterface is copy, $pathFindingInfo is copy, $mapArray is copy) {
        my $geographicMapCellPositionFactory = $geographicMapInterface.getGeographicMapCellPositionFactory_0();
        my $allBinaryTiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0();
        my $totalColumns = $allBinaryTiledLayer.getColumns_0();
        my $totalRows = $allBinaryTiledLayer.getRows_0();
        {
            my $column = 0;
            loop (; ($column < $totalColumns); JR.inc('INT', $column, 1)) {
            {
                my $row = 0;
                loop (; ($row < $totalRows); JR.inc('INT', $row, 1)) {
                self.buildPathFindingNodesForCellPosition_4($geographicMapInterface, $pathFindingInfo, $mapArray, $geographicMapCellPositionFactory.getAt_2($column, $row));
            }
            }
        }
        }
    }
}


JR.register('org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory', org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory);

