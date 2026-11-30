# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
use v6.d;
need JR;
need java::lang::Object;
my $jci_PathFindingNodeCostInfoData;
my $jsf_PathFindingNodeCostInfoData__instance = Any;

class org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoData is java::lang::Object {
    has $.jf_MAX_TOTAL_COST is rw = 0;
    has $.jf_MAX_NODE_COST is rw = 0;

    submethod TWEAK() { $jci_PathFindingNodeCostInfoData or org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoData.jclinit; }

    method jclinit() {
        return if $jci_PathFindingNodeCostInfoData;
        $jci_PathFindingNodeCostInfoData = True;
        $jsf_PathFindingNodeCostInfoData__instance = JR.c('org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoData').new.jinit_PathFindingNodeCostInfoData_0();
    }
    method jsget_instance() is rw { $jci_PathFindingNodeCostInfoData or org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoData.jclinit; $jsf_PathFindingNodeCostInfoData__instance }

    method initFields_PathFindingNodeCostInfoData() {
        $!jf_MAX_TOTAL_COST = JR.c('java::lang::Integer').jsget_MAX_VALUE;
        $!jf_MAX_NODE_COST = JR.idiv(JR.c('java::lang::Integer').jsget_MAX_VALUE, 10000);
        self;
    }
    method getInstance_0() {
        $jci_PathFindingNodeCostInfoData or org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoData.jclinit;
        return $jsf_PathFindingNodeCostInfoData__instance;
    }
    method jinit_PathFindingNodeCostInfoData_0() {
        self.jinit_Object_0();
        self.initFields_PathFindingNodeCostInfoData();
        self;
    }
}


JR.register('org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoData', org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoData);

