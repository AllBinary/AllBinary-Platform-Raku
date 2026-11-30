# Generated Code Do Not Modify
# package org.allbinary.game.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::media::graphics::geography::map::racetrack::BasePathFinderGraphVisitor;
my $jci_PathFinderGraphHackVisitor;

class org::allbinary::game::media::graphics::geography::map::racetrack::PathFinderGraphHackVisitor is org::allbinary::game::media::graphics::geography::map::racetrack::BasePathFinderGraphVisitor {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_PathFinderGraphHackVisitor or org::allbinary::game::media::graphics::geography::map::racetrack::PathFinderGraphHackVisitor.jclinit; }

    method jclinit() {
        return if $jci_PathFinderGraphHackVisitor;
        $jci_PathFinderGraphHackVisitor = True;
        org::allbinary::game::media::graphics::geography::map::racetrack::BasePathFinderGraphVisitor.jclinit;
    }

    method initFields_PathFinderGraphHackVisitor() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_PathFinderGraphHackVisitor_4($geographicMapInterface is copy, $edgeMinimum is copy, $minPathWeight is copy, $maxPathWeight is copy) {
        self.jinit_BasePathFinderGraphVisitor_4($geographicMapInterface, $edgeMinimum, $minPathWeight, $maxPathWeight);
        self.initFields_PathFinderGraphHackVisitor();
        self;
    }
    multi method visit_3($graph is copy where { !.defined || JR.instanceOf($_, JR.c('org::jgrapht::graph::SimpleWeightedGraph')) }, $startPathFindingNodeList is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::util::BasicArrayList')) }, $endPathFindingNodeList is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::util::BasicArrayList')) }) {
        self.fixStart_2($graph, $startPathFindingNodeList);
        self.fixEnd_2($graph, $endPathFindingNodeList);
        self.fixOverPassEdges_1($graph);
    }
    method fixStart_2($graph is copy, $startPathFindingNodeList is copy) {
        my $geographicMapCellPositionFactory = self.jf_geographicMapInterface.getGeographicMapCellPositionFactory_0();
        my $tiledLayer = self.jf_geographicMapInterface.getAllBinaryTiledLayer_0();
        {
            my $index = JR.i32($startPathFindingNodeList.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $startPathFindingNode = $startPathFindingNodeList.get_1($index);
            my $geographicMapCellPosition = $startPathFindingNode.jf_geographicMapCellPosition;
            my $column = $geographicMapCellPosition.getColumn_0();
            my $row = $geographicMapCellPosition.getRow_0();
            my $nextRow = JR.i32($row + 1);
            if ($tiledLayer.isOnTileLayer_2($column, $nextRow)) {
                my $geographicMapCellPositionNeighbor = $geographicMapCellPositionFactory.getAt_2($column, $nextRow);
                $graph.removeEdge_2($geographicMapCellPosition, $geographicMapCellPositionNeighbor);
            }
        }
        }
    }
    method fixEnd_2($graph is copy, $endPathFindingNodeList is copy) {
        my $geographicMapCellPositionFactory = self.jf_geographicMapInterface.getGeographicMapCellPositionFactory_0();
        my $tiledLayer = self.jf_geographicMapInterface.getAllBinaryTiledLayer_0();
        {
            my $index = JR.i32($endPathFindingNodeList.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $endPathFindingNode = $endPathFindingNodeList.get_1($index);
            my $geographicMapCellPosition = $endPathFindingNode.jf_geographicMapCellPosition;
            $graph.addVertex_1($geographicMapCellPosition);
            my $column = $geographicMapCellPosition.getColumn_0();
            my $row = $geographicMapCellPosition.getRow_0();
            my $nextRow = JR.i32($row + 1);
            if ($tiledLayer.isOnTileLayer_2($column, $nextRow)) {
                my $geographicMapCellPositionNeighbor = $geographicMapCellPositionFactory.getAt_2($column, $nextRow);
                $graph.addEdge_2($geographicMapCellPosition, $geographicMapCellPositionNeighbor);
            }
        }
        }
    }
    method fixOverPassEdges_1($graph is copy) {
        my $geographicMapCellPositionFactory = self.jf_geographicMapInterface.getGeographicMapCellPositionFactory_0();
        my $raceTrackGeographicMap = self.jf_geographicMapInterface;
        my $CellPositionArray = $raceTrackGeographicMap.getRaceTrackData_0().getOverPassGeographicMapCellPositionArray_0();
        {
            my $index = JR.i32($CellPositionArray.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $overPassGeographicMapCellPosition = $CellPositionArray[$index];
            $!jf_logUtil.putF_3((JR.s((JR.s((JR.s('Fixing Over Pass: ') ~ JR.str($overPassGeographicMapCellPosition.getColumn_0()))) ~ JR.s(', '))) ~ JR.str($overPassGeographicMapCellPosition.getRow_0())), self, 'fixOverPassEdges');
            my $underPassGeographicMapCellPosition = $geographicMapCellPositionFactory.getAt_2($overPassGeographicMapCellPosition.getColumn_0(), $overPassGeographicMapCellPosition.getRow_0());
            my $rightUnderPassGeographicMapCellPosition = $geographicMapCellPositionFactory.getAt_2(JR.i32($overPassGeographicMapCellPosition.getColumn_0() + 1), $overPassGeographicMapCellPosition.getRow_0());
            my $leftUnderPassGeographicMapCellPosition = $geographicMapCellPositionFactory.getAt_2(JR.i32($overPassGeographicMapCellPosition.getColumn_0() - 1), $overPassGeographicMapCellPosition.getRow_0());
            $graph.removeEdge_2($underPassGeographicMapCellPosition, $rightUnderPassGeographicMapCellPosition);
            $graph.removeEdge_2($underPassGeographicMapCellPosition, $leftUnderPassGeographicMapCellPosition);
            $graph.addVertex_1($overPassGeographicMapCellPosition);
            $graph.addEdge_2($overPassGeographicMapCellPosition, $rightUnderPassGeographicMapCellPosition);
            $graph.addEdge_2($overPassGeographicMapCellPosition, $leftUnderPassGeographicMapCellPosition);
        }
        }
    }
    method fixPath_3($startPathFindingNodeList is copy, $endPathFindingNodeList is copy, $pathList is copy) {
        {
            my $index = JR.i32($startPathFindingNodeList.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $endPathFindingNode = $endPathFindingNodeList.get_1($index);
            my $startPathFindingNode = $startPathFindingNodeList.get_1($index);
            if (JR.c('org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil').getInstance_0().isSameCellPosition_2($startPathFindingNode.jf_geographicMapCellPosition, $endPathFindingNode.jf_geographicMapCellPosition)) {
                if ($pathList.remove_1($endPathFindingNode.jf_geographicMapCellPosition)) {
                    $pathList.remove_1($startPathFindingNode.jf_geographicMapCellPosition);
                    $pathList.addAt_2(0, $startPathFindingNode.jf_geographicMapCellPosition);
                }
            }
        }
        }
        self.removeOverPassEdges_1($pathList);
    }
    method removeOverPassEdges_1($pathList is copy) {
        my $geographicMapCellPositionFactory = self.jf_geographicMapInterface.getGeographicMapCellPositionFactory_0();
        my $raceTrackGeographicMap = self.jf_geographicMapInterface;
        my $CellPositionArray = $raceTrackGeographicMap.getRaceTrackData_0().getOverPassGeographicMapCellPositionArray_0();
        {
            my $index = JR.i32($CellPositionArray.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $overPassGeographicMapCellPosition = $CellPositionArray[$index];
            my $underPassGeographicMapCellPosition = $geographicMapCellPositionFactory.getAt_2($overPassGeographicMapCellPosition.getColumn_0(), $overPassGeographicMapCellPosition.getRow_0());
            my $indexOf = $pathList.indexOf_1($overPassGeographicMapCellPosition);
            if (($indexOf != JR.i32(-1))) {
                $pathList.set_2($indexOf, $underPassGeographicMapCellPosition);
            }
        }
        }
    }
    multi method isValid_1($graphPath is copy where { !.defined || JR.instanceOf($_, JR.c('org::jgrapht::GraphPath')) }) {
        if (((($graphPath.getEdgeList_0().size_0() > self.jf_edgeMinimum) && ($graphPath.getWeight_0() < self.jf_maxPathWeight)) && ($graphPath.getWeight_0() > self.jf_minPathWeight))) {
            return True;
        } else {
            return False;
        }
    }
}


JR.register('org::allbinary::game::media::graphics::geography::map::racetrack::PathFinderGraphHackVisitor', org::allbinary::game::media::graphics::geography::map::racetrack::PathFinderGraphHackVisitor);

