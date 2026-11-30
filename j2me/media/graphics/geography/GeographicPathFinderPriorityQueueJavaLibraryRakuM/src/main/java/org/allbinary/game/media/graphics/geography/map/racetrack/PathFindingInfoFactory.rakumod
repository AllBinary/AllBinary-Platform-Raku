# Generated Code Do Not Modify
# package org.allbinary.game.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::racetrack::BasePathFindingInfoFactory;
my $jci_PathFindingInfoFactory;
my $jsf_PathFindingInfoFactory__instance = Any;
my $jsf_PathFindingInfoFactory__MAX = 32768;

class org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory is org::allbinary::media::graphics::geography::map::racetrack::BasePathFindingInfoFactory {
    has $.jf_pathFindingInfo is rw = Any;
    has $.jf_pathFinder is rw = Any;

    submethod TWEAK() { $jci_PathFindingInfoFactory or org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory.jclinit; }

    method jclinit() {
        return if $jci_PathFindingInfoFactory;
        $jci_PathFindingInfoFactory = True;
        org::allbinary::media::graphics::geography::map::racetrack::BasePathFindingInfoFactory.jclinit;
        $jsf_PathFindingInfoFactory__instance = JR.c('org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory').new.jinit_PathFindingInfoFactory_0();
    }
    method jsget_instance() is rw { $jci_PathFindingInfoFactory or org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory.jclinit; $jsf_PathFindingInfoFactory__instance }
    method jsget_MAX() is rw { $jci_PathFindingInfoFactory or org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory.jclinit; $jsf_PathFindingInfoFactory__MAX }

    method initFields_PathFindingInfoFactory() {
        self;
    }
    method getInstance_0() {
        $jci_PathFindingInfoFactory or org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory.jclinit;
        return $jsf_PathFindingInfoFactory__instance;
    }
    method initMax_1($max is copy) {
        $jci_PathFindingInfoFactory or org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory.jclinit;
        $jsf_PathFindingInfoFactory__MAX = $max;
    }
    method jinit_PathFindingInfoFactory_0() {
        self.jinit_BasePathFindingInfoFactory_0();
        self.initFields_PathFindingInfoFactory();
        $!jf_pathFindingInfo = JR.c('org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo').new.jinit_PathFindingInfo_3(JR.c('org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactory').new.jinit_PathFindingNodeCostInfoFactory_1($jsf_PathFindingInfoFactory__MAX), JR.c('org::allbinary::util::BasicArrayListS').new.jinit_BasicArrayListS_1(1), JR.c('org::allbinary::util::BasicArrayListS').new.jinit_BasicArrayListS_1(1));
        $!jf_pathFinder = JR.c('org::allbinary::media::graphics::geography::pathfinding::PathFinder').new.jinit_PathFinder_0();
        self;
    }
    method getInstancePathFindingInfo_2($geographicMapInterface is copy, $mapArray is copy) {
        my $pathFindingInfo = JR.c('org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo').new.jinit_PathFindingInfo_3($!jf_pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface_0(), JR.c('org::allbinary::util::BasicArrayListS').new.jinit_BasicArrayListS_1(1), JR.c('org::allbinary::util::BasicArrayListS').new.jinit_BasicArrayListS_1(1));
        JR.c('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackRoadsGeographicMapCellHistoryFactory').getInstance_0().init_0();
        self.init_3($geographicMapInterface, $pathFindingInfo, $mapArray);
        $!jf_pathFinder.init_1($geographicMapInterface);
        $pathFindingInfo.setPathFinder_1($!jf_pathFinder);
        return $pathFindingInfo;
    }
    method init_3($geographicMapInterface is copy, $pathFindingInfo is copy, $mapArray is copy) {
        self.org::allbinary::media::graphics::geography::map::racetrack::BasePathFindingInfoFactory::init_3($geographicMapInterface, $pathFindingInfo, $mapArray);
        self.buildPathFindingNodes_3($geographicMapInterface, $pathFindingInfo, $mapArray);
    }
    method buildPathFindingNodesForCellPosition_4($geographicMapInterface is copy, $pathFindingInfo is copy, $mapArray is copy, $cellPosition is copy) {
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

