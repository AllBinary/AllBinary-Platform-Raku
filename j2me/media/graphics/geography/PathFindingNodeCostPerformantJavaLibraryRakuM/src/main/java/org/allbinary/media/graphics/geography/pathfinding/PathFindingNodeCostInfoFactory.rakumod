# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryBase;
my $jci_PathFindingNodeCostInfoFactory;

class org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactory is org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryBase {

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
        self;
    }
    method create_5($geographicMapInterface is copy, $goingToGeographicMapCellPosition is copy, $geographicMapCellPosition is copy, $costFromStart is copy, $costToEnd is copy) {
    }
    method getTotalCost_3($geographicMapInterface is copy, $comingFromGeographicMapCellPosition is copy, $geographicMapCellPosition is copy) {
        my $geographicMapCellType = $geographicMapInterface.getCellTypeAt_1($comingFromGeographicMapCellPosition);
        my $geographicMapCellType2 = $geographicMapInterface.getCellTypeAt_1($geographicMapCellPosition);
        my $raceTrackGeographicMapCellType = $geographicMapCellType;
        my $raceTrackGeographicMapCellType2 = $geographicMapCellType2;
        return JR.i64($raceTrackGeographicMapCellType.getTravelCost_0() + $raceTrackGeographicMapCellType2.getTravelCost_0());
    }
}


JR.register('org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactory', org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactory);

