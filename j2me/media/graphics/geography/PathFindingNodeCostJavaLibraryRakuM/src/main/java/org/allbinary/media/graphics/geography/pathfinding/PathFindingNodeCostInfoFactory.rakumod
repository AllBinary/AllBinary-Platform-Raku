# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryBase;
my $jci_PathFindingNodeCostInfoFactory;

class org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactory is org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryBase {
    has $.jf_pathFindingNodeCostInfoAdjacencyList is rw = Any;

    submethod TWEAK() { $jci_PathFindingNodeCostInfoFactory or org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactory.jclinit; }

    method jclinit() {
        return if $jci_PathFindingNodeCostInfoFactory;
        $jci_PathFindingNodeCostInfoFactory = True;
        org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryBase.jclinit;
    }

    method initFields_PathFindingNodeCostInfoFactory() {
        self;
    }
    method jinit_PathFindingNodeCostInfoFactory_1($max is copy) {
        self.jinit_PathFindingNodeCostInfoFactoryBase_0();
        self.initFields_PathFindingNodeCostInfoFactory();
        $!jf_pathFindingNodeCostInfoAdjacencyList = JR.newArray2($max, $max, Any);
        self;
    }
    method create_5($geographicMapInterface is copy, $goingToGeographicMapCellPosition is copy, $geographicMapCellPosition is copy, $costFromStart is copy, $costToEnd is copy) {
        self.getInstance_4($goingToGeographicMapCellPosition, $geographicMapCellPosition, $costFromStart, $costToEnd);
    }
    method getInstance_4($goingToGeographicMapCellPosition is copy, $geographicMapCellPosition is copy, $costFromStart is copy, $costToEnd is copy) {
        my $pathFindingNodeCostInfo = self.getInstance_2($goingToGeographicMapCellPosition, $geographicMapCellPosition);
        if ((!($pathFindingNodeCostInfo).defined)) {
            $pathFindingNodeCostInfo = JR.c('org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfo').new.jinit_PathFindingNodeCostInfo_2($costFromStart, $costToEnd);
            $pathFindingNodeCostInfo.setCalculatedTotalCost_0();
            $!jf_pathFindingNodeCostInfoAdjacencyList[$geographicMapCellPosition.getId_0()][$goingToGeographicMapCellPosition.getId_0()] = $pathFindingNodeCostInfo;
        } else {
            $pathFindingNodeCostInfo.setCostFromStart_1($costFromStart);
            $pathFindingNodeCostInfo.setCostToEnd_1($costToEnd);
            $pathFindingNodeCostInfo.setCalculatedTotalCost_0();
        }
        return $pathFindingNodeCostInfo;
    }
    method getInstance_2($goingToFromGeographicMapCellPosition is copy, $geographicMapCellPosition is copy) {
        return $!jf_pathFindingNodeCostInfoAdjacencyList[$geographicMapCellPosition.getId_0()][$goingToFromGeographicMapCellPosition.getId_0()];
    }
    method getTotalCost_3($geographicMapInterface is copy, $comingFromGeographicMapCellPosition is copy, $geographicMapCellPosition is copy) {
        return self.getInstance_2($comingFromGeographicMapCellPosition, $geographicMapCellPosition).jf_totalCostP;
    }
}


JR.register('org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactory', org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactory);

