# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::pathfinding::PathFindingInfoInterface;
my $jci_PathFindingInfo;
my $jsf_PathFindingInfo__NULL_PATH_FINDING_INFO = Any;

class org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo is java::lang::Object does org::allbinary::media::graphics::geography::pathfinding::PathFindingInfoInterface {
    has $.jf_pathFinder is rw = Any;
    has $.jf_startPathFindingNodeList is rw = Any;
    has $.jf_endPathFindingNodeList is rw = Any;
    has $.jf_pathFindingNodeCostInfoFactoryInterface is rw = Any;

    submethod TWEAK() { $jci_PathFindingInfo or org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo.jclinit; }

    method jclinit() {
        return if $jci_PathFindingInfo;
        $jci_PathFindingInfo = True;
        $jsf_PathFindingInfo__NULL_PATH_FINDING_INFO = JR.c('org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo').new.jinit_PathFindingInfo_3(JR.c('org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryBase').jsget_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE, JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0(), JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0());
    }
    method jsget_NULL_PATH_FINDING_INFO() is rw { $jci_PathFindingInfo or org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo.jclinit; $jsf_PathFindingInfo__NULL_PATH_FINDING_INFO }

    method initFields_PathFindingInfo() {
        $!jf_pathFinder = JR.c('org::allbinary::media::graphics::geography::pathfinding::GeographicPathFinderBase').jsget_NULL_GEOGRAPHIC_PATH_FINDER_BASE;
        self;
    }
    method jinit_PathFindingInfo_3($pathFindingNodeCostInfoFactoryInterface is copy, $startPathFindingNodeList is copy, $endPathFindingNodeList is copy) {
        self.jinit_Object_0();
        self.initFields_PathFindingInfo();
        $!jf_pathFindingNodeCostInfoFactoryInterface = $pathFindingNodeCostInfoFactoryInterface;
        $!jf_startPathFindingNodeList = $startPathFindingNodeList;
        $!jf_endPathFindingNodeList = $endPathFindingNodeList;
        self;
    }
    method getStartPathFindingNodeList_0() {
        return $!jf_startPathFindingNodeList;
    }
    method getEndPathFindingNodeList_0() {
        return $!jf_endPathFindingNodeList;
    }
    method getPathFinder_0() {
        return $!jf_pathFinder;
    }
    method addStartPathFindingNode_1($startPathFindingNode is copy) {
        $!jf_startPathFindingNodeList.add_1($startPathFindingNode);
    }
    method addEndPathFindingNode_1($endPathFindingNode is copy) {
        $!jf_endPathFindingNodeList.add_1($endPathFindingNode);
    }
    method setPathFinder_1($pathFinder is copy) {
        $!jf_pathFinder = $pathFinder;
    }
    method getPathFindingNodeCostInfoFactoryInterface_0() {
        return $!jf_pathFindingNodeCostInfoFactoryInterface;
    }
}


JR.register('org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo', org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo);

