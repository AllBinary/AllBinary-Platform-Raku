# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::pathfinding::PathFindingNode;
need java::lang::Comparable;
my $jci_PathFindingNodeCost;
my $jsf_PathFindingNodeCost__NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY = Any;

class org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCost is org::allbinary::media::graphics::geography::pathfinding::PathFindingNode does java::lang::Comparable {
    has $.jf_commonSeps is rw = Any;
    has $.jf_pathFindingNodeCostInfoP is rw = Any;

    submethod TWEAK() { $jci_PathFindingNodeCost or org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCost.jclinit; }

    method jclinit() {
        return if $jci_PathFindingNodeCost;
        $jci_PathFindingNodeCost = True;
        org::allbinary::media::graphics::geography::pathfinding::PathFindingNode.jclinit;
        $jsf_PathFindingNodeCost__NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY = JR.newArray2(0, 0, Any);
    }
    method jsget_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY() is rw { $jci_PathFindingNodeCost or org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCost.jclinit; $jsf_PathFindingNodeCost__NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY }

    method initFields_PathFindingNodeCost() {
        $!jf_commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        self;
    }
    method jinit_PathFindingNodeCost_3($parent is copy, $geographicMapCellPosition is copy, $pathFindingNodeCostInfo is copy) {
        self.jinit_PathFindingNode_2($parent, $geographicMapCellPosition);
        self.initFields_PathFindingNodeCost();
        $!jf_pathFindingNodeCostInfoP = $pathFindingNodeCostInfo;
        if ((!(self.jf_geographicMapCellPosition).defined)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No GeographicMapCellPosition'));
        }
        if ((!(self.getPathFindingNodeCostInfo_0()).defined)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No PathFindingNodeCostInfo'));
        }
        self;
    }
    method getPathFindingNodeCostInfo_0() {
        return $!jf_pathFindingNodeCostInfoP;
    }
    method setPathFindingNodeCostInfo_1($pathFindingNodeCostInfo is copy) {
        $!jf_pathFindingNodeCostInfoP = $pathFindingNodeCostInfo;
    }
    method compareTo_1($pathFindingNodeCost is copy) {
        return $!jf_pathFindingNodeCostInfoP.compareTo_1($pathFindingNodeCost.jf_pathFindingNodeCostInfoP);
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(JR.getClass(self).getName_0());
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_COLON_SEP);
        $stringBuffer.append_1(self.getPathFindingNodeCostInfo_0().toString_0());
        $stringBuffer.append_1(' Path: ');
        $stringBuffer.append_1(self.jf_geographicMapCellPosition.toString_0());
        my $pathFindingNode = self.jf_parent;
        while ((($pathFindingNode).defined)) {
            $stringBuffer.append_1($pathFindingNode.jf_geographicMapCellPosition.toString_0());
            $stringBuffer.append_1($!jf_commonSeps.jf_SPACE);
            $pathFindingNode = $pathFindingNode.jf_parent;
        }
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCost', org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCost);

