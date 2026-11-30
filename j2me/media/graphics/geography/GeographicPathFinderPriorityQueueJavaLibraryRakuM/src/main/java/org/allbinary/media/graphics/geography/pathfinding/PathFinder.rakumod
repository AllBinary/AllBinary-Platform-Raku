# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::pathfinding::GeographicPathFinderBase;
my $jci_PathFinder;

class org::allbinary::media::graphics::geography::pathfinding::PathFinder is org::allbinary::media::graphics::geography::pathfinding::GeographicPathFinderBase {
    has $.jf_logUtil is rw = Any;
    has $.jf_basicArrayListUtil is rw = Any;
    has $.jf_mathUtil is rw = Any;
    has $.jf_openPriorityQueue is rw = Any;
    has $.jf_closedSet is rw = Any;
    has $.jf_geographicMapInterface is rw = Any;
    has $.jf_costArray is rw = Any;

    submethod TWEAK() { $jci_PathFinder or org::allbinary::media::graphics::geography::pathfinding::PathFinder.jclinit; }

    method jclinit() {
        return if $jci_PathFinder;
        $jci_PathFinder = True;
        org::allbinary::media::graphics::geography::pathfinding::GeographicPathFinderBase.jclinit;
    }

    method initFields_PathFinder() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_basicArrayListUtil = JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0();
        $!jf_mathUtil = JR.c('org::allbinary::logic::math::MathUtil').getInstance_0();
        $!jf_openPriorityQueue = JR.c('org::allbinary::util::ABPriorityQueue').new.jinit_ABPriorityQueue_0();
        $!jf_closedSet = JR.c('org::allbinary::util::ABHashSet').new.jinit_ABHashSet_0();
        $!jf_geographicMapInterface = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
        $!jf_costArray = JR.c('org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCost').jsget_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY;
        self;
    }

    method jinit_PathFinder_0() {
        self.jinit_GeographicPathFinderBase_0();
        self.initFields_PathFinder();
        self;
    }
    method init_1($geographicMapInterface is copy) {
        $!jf_geographicMapInterface = $geographicMapInterface;
        my $tiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0();
        $!jf_costArray = JR.newArray2($tiledLayer.getColumns_0(), $tiledLayer.getRows_0(), Any);
        my $basicGeographicMapCellPositionFactory = $geographicMapInterface.getGeographicMapCellPositionFactory_0();
        my $node = Any;
        my $sizeX = $!jf_costArray.elems;
        my $sizeY = $!jf_costArray[0].elems;
        {
            my $column = 0;
            loop (; ($column < $sizeX); JR.inc('INT', $column, 1)) {
            {
                my $row = 0;
                loop (; ($row < $sizeY); JR.inc('INT', $row, 1)) {
                my $geographicMapCellType = $geographicMapInterface.getCellTypeAt_1($basicGeographicMapCellPositionFactory.getAt_2($column, $row));
                my $raceTrackGeographicMapCellType = $geographicMapCellType;
                $node = JR.c('org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCost').new.jinit_PathFindingNodeCost_3(JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT, $basicGeographicMapCellPositionFactory.getAt_2($column, $row), JR.c('org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfo').new.jinit_PathFindingNodeCostInfo_2($raceTrackGeographicMapCellType.getTravelCost_0(), JR.i32(-1)));
                $!jf_costArray[$column][$row] = $node;
            }
            }
        }
        }
    }
    method searchTotalPath_3($startPathFindingNodeList is copy, $endPathFindingNodeList is copy, $totalPaths is copy) {
        {
            return self.search_2($startPathFindingNodeList.get_1(0), $endPathFindingNodeList.get_1(0));
            CATCH { default {
                my $jcaughtN72369 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72369, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72369;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'search', $e);
            return $!jf_basicArrayListUtil.getImmutableInstance_0();
                } else {
                    JR.throw($jcaughtN72369);
                }
            } }
        }
    }
    method searchTotalPathN_4($startPathFindingNodeList is copy, $endPathFindingNodeList is copy, $totalPaths is copy, $multipassState is copy) {
        if (($multipassState.jf_step == 0)) {
            JR.inc('INT', $multipassState.jf_step, 1);
        } elsif (($multipassState.jf_step == 1)) {
            self.searchStart_3($startPathFindingNodeList.get_1(0), $endPathFindingNodeList.get_1(0), $multipassState);
        } elsif (($multipassState.jf_step == 2)) {
            return self.searchN_3($startPathFindingNodeList.get_1(0), $endPathFindingNodeList.get_1(0), $multipassState);
        }
        return $!jf_basicArrayListUtil.getImmutableInstance_0();
    }
    method search_2($startPathFindingNode is copy, $endPathFindingNode is copy) {
        my $list = self.findPath_2($startPathFindingNode.jf_geographicMapCellPosition, $endPathFindingNode.jf_geographicMapCellPosition);
        my $pathList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $pathList.add_1($list);
        return $pathList;
    }
    method searchStart_3($startPathFindingNode is copy, $endPathFindingNode is copy, $multipassState is copy) {
        self.findPathStart_3($startPathFindingNode.jf_geographicMapCellPosition, $endPathFindingNode.jf_geographicMapCellPosition, $multipassState);
    }
    method searchN_3($startPathFindingNode is copy, $endPathFindingNode is copy, $multipassState is copy) {
        my $list = self.findPathEnd_3($startPathFindingNode.jf_geographicMapCellPosition, $endPathFindingNode.jf_geographicMapCellPosition, $multipassState);
        if ((!($list).defined)) {
            return $!jf_basicArrayListUtil.getImmutableInstance_0();
        }
        my $pathList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $pathList.add_1($list);
        $multipassState.jf_iteration = 0;
        $multipassState.jf_step = 0;
        return $pathList;
    }
    method findPath_2($start is copy, $target is copy) {
        $!jf_openPriorityQueue.clear_0();
        $!jf_closedSet.clear_0();
        my $discoveryCalculation = 0;
        my $node = Any;
        my $targetColumn = $target.getColumn_0();
        my $targetRow = $target.getRow_0();
        my $sizeX = $!jf_costArray.elems;
        my $sizeY = $!jf_costArray[0].elems;
        {
            my $column = 0;
            loop (; ($column < $sizeX); JR.inc('INT', $column, 1)) {
            {
                my $row = 0;
                loop (; ($row < $sizeY); JR.inc('INT', $row, 1)) {
                $discoveryCalculation = JR.i64($!jf_mathUtil.abs_1(JR.i32($column - $targetColumn)) + $!jf_mathUtil.abs_1(JR.i32($row - $targetRow)));
                $node = $!jf_costArray[$column][$row];
                $node.jf_pathFindingNodeCostInfoP.jf_totalCostP = 0;
                $node.jf_pathFindingNodeCostInfoP.jf_costToEndP = $discoveryCalculation;
            }
            }
        }
        }
        my $startNode = $!jf_costArray[$start.getColumn_0()][$start.getRow_0()];
        $!jf_openPriorityQueue.add_1($startNode);
        my $geographicMapInterface = $!jf_geographicMapInterface;
        my $basicGeographicMapCellPositionFactory = $geographicMapInterface.getGeographicMapCellPositionFactory_0();
        my $allBinaryTiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0();
        my $targetNode = $!jf_costArray[$target.getColumn_0()][$target.getRow_0()];
        my $current = Any;
        repeat {
            $current = $!jf_openPriorityQueue.poll_0();
            $!jf_closedSet.add_1($current);
            if ($current.equals_1($targetNode)) {
                return self.extractPath_2($start, $current);
            }
            my $neighbor = Any;
            my $neighborInfo = Any;
            my $calculatedCost = 0;
            {
                my $column = JR.i32($current.jf_geographicMapCellPosition.getColumn_0() - 1);
                loop (; ($column < JR.i32($current.jf_geographicMapCellPosition.getColumn_0() + 2)); JR.inc('INT', $column, 1)) {
                {
                    my $row = JR.i32($current.jf_geographicMapCellPosition.getRow_0() - 1);
                    loop (; ($row < JR.i32($current.jf_geographicMapCellPosition.getRow_0() + 2)); JR.inc('INT', $row, 1)) {
                    if (((((($column > 0) && ($row > 0)) && ($column < $allBinaryTiledLayer.getColumns_0())) && ($row < $allBinaryTiledLayer.getRows_0())) && $geographicMapInterface.isOnMap_1($basicGeographicMapCellPositionFactory.getAt_2($column, $row)))) {
                        $neighbor = $!jf_costArray[$column][$row];
                        if ($!jf_closedSet.contains_1($neighbor)) {
                            next;
                        }
                        $neighborInfo = $neighbor.jf_pathFindingNodeCostInfoP;
                        $calculatedCost = JR.i64(JR.i64($neighborInfo.jf_costToEndP + $neighborInfo.jf_costFromStartP) + $current.jf_pathFindingNodeCostInfoP.jf_totalCostP);
                        if ((($calculatedCost < $neighborInfo.jf_totalCostP) || (!$!jf_openPriorityQueue.contains_1($neighbor)))) {
                            $neighborInfo.jf_totalCostP = $calculatedCost;
                            $neighbor.jf_parent = $current;
                            if ((!$!jf_openPriorityQueue.contains_1($neighbor))) {
                                if ($geographicMapInterface.isOfFourDirections_2($current.jf_geographicMapCellPosition, $neighbor.jf_geographicMapCellPosition)) {
                                    $!jf_openPriorityQueue.add_1($neighbor);
                                }
                            }
                        }
                    }
                }
                }
            }
            }
        } while ((!$!jf_openPriorityQueue.isEmpty_0()));
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method findPathStart_3($start is copy, $target is copy, $multipassState is copy) {
        $!jf_openPriorityQueue.clear_0();
        $!jf_closedSet.clear_0();
        my $discoveryCalculation = 0;
        my $node = Any;
        my $targetColumn = $target.getColumn_0();
        my $targetRow = $target.getRow_0();
        my $sizeX = $!jf_costArray.elems;
        my $sizeY = $!jf_costArray[0].elems;
        {
            my $column = 0;
            loop (; ($column < $sizeX); JR.inc('INT', $column, 1)) {
            {
                my $row = 0;
                loop (; ($row < $sizeY); JR.inc('INT', $row, 1)) {
                $discoveryCalculation = JR.i64($!jf_mathUtil.abs_1(JR.i32($column - $targetColumn)) + $!jf_mathUtil.abs_1(JR.i32($row - $targetRow)));
                $node = $!jf_costArray[$column][$row];
                $node.jf_pathFindingNodeCostInfoP.jf_totalCostP = 0;
                $node.jf_pathFindingNodeCostInfoP.jf_costToEndP = $discoveryCalculation;
            }
            }
        }
        }
        my $startNode = $!jf_costArray[$start.getColumn_0()][$start.getRow_0()];
        $!jf_openPriorityQueue.add_1($startNode);
        JR.inc('INT', $multipassState.jf_step, 1);
    }
    method findPathEnd_3($start is copy, $target is copy, $multipassState is copy) {
        my $geographicMapInterface = $!jf_geographicMapInterface;
        my $basicGeographicMapCellPositionFactory = $geographicMapInterface.getGeographicMapCellPositionFactory_0();
        my $allBinaryTiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0();
        my $targetNode = $!jf_costArray[$target.getColumn_0()][$target.getRow_0()];
        my $current = Any;
        my $total = 0;
        repeat {
            $current = $!jf_openPriorityQueue.poll_0();
            $!jf_closedSet.add_1($current);
            if ($current.equals_1($targetNode)) {
                return self.extractPath_2($start, $current);
            }
            my $neighbor = Any;
            my $neighborInfo = Any;
            my $calculatedCost = 0;
            {
                my $column = JR.i32($current.jf_geographicMapCellPosition.getColumn_0() - 1);
                loop (; ($column < JR.i32($current.jf_geographicMapCellPosition.getColumn_0() + 2)); JR.inc('INT', $column, 1)) {
                {
                    my $row = JR.i32($current.jf_geographicMapCellPosition.getRow_0() - 1);
                    loop (; ($row < JR.i32($current.jf_geographicMapCellPosition.getRow_0() + 2)); JR.inc('INT', $row, 1)) {
                    if (((((($column > 0) && ($row > 0)) && ($column < $allBinaryTiledLayer.getColumns_0())) && ($row < $allBinaryTiledLayer.getRows_0())) && $geographicMapInterface.isOnMap_1($basicGeographicMapCellPositionFactory.getAt_2($column, $row)))) {
                        $neighbor = $!jf_costArray[$column][$row];
                        if ($!jf_closedSet.contains_1($neighbor)) {
                            next;
                        }
                        $neighborInfo = $neighbor.jf_pathFindingNodeCostInfoP;
                        $calculatedCost = JR.i64(JR.i64($neighborInfo.jf_costToEndP + $neighborInfo.jf_costFromStartP) + $current.jf_pathFindingNodeCostInfoP.jf_totalCostP);
                        if ((($calculatedCost < $neighborInfo.jf_totalCostP) || (!$!jf_openPriorityQueue.contains_1($neighbor)))) {
                            $neighborInfo.jf_totalCostP = $calculatedCost;
                            $neighbor.jf_parent = $current;
                            if ((!$!jf_openPriorityQueue.contains_1($neighbor))) {
                                if ($geographicMapInterface.isOfFourDirections_2($current.jf_geographicMapCellPosition, $neighbor.jf_geographicMapCellPosition)) {
                                    $!jf_openPriorityQueue.add_1($neighbor);
                                }
                            }
                        }
                    }
                }
                }
            }
            }
            JR.inc('INT', $total, 1);
            if (($total > 10)) {
                return $!jf_basicArrayListUtil.getImmutableInstance_0();
            }
        } while ((!$!jf_openPriorityQueue.isEmpty_0()));
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method extractPath_2($start is copy, $current is copy) {
        my $path = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        while ((!JR.same($current.jf_parent, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $path.add_1($current.jf_geographicMapCellPosition);
            $current = $current.jf_parent;
        }
        $path.add_1($start);
        $!jf_basicArrayListUtil.reverse_1($path);
        return $path;
    }
}


JR.register('org::allbinary::media::graphics::geography::pathfinding::PathFinder', org::allbinary::media::graphics::geography::pathfinding::PathFinder);

