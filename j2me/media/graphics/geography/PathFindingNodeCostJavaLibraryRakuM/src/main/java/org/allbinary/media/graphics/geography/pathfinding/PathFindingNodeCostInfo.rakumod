# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
use v6.d;
need JR;
need java::lang::Object;
need java::lang::Comparable;
my $jci_PathFindingNodeCostInfo;

class org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfo is java::lang::Object does java::lang::Comparable {
    has $.jf_pathFindingNodeCostInfoData is rw = Any;
    has $.jf_costFromStartP is rw = 0;
    has $.jf_costToEndP is rw = 0;
    has $.jf_totalCostP is rw = 0;

    submethod TWEAK() { $jci_PathFindingNodeCostInfo or org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfo.jclinit; }

    method jclinit() {
        return if $jci_PathFindingNodeCostInfo;
        $jci_PathFindingNodeCostInfo = True;
    }

    method initFields_PathFindingNodeCostInfo() {
        $!jf_pathFindingNodeCostInfoData = JR.c('org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoData').getInstance_0();
        self;
    }
    method jinit_PathFindingNodeCostInfo_2($costFromStart is copy, $costToGoal is copy) {
        self.jinit_Object_0();
        self.initFields_PathFindingNodeCostInfo();
        $!jf_costFromStartP = $costFromStart;
        $!jf_costToEndP = $costToGoal;
        self.setCalculatedTotalCost_0();
        self;
    }
    method setCostToEnd_1($costToEnd is copy) {
        $!jf_costToEndP = $costToEnd;
    }
    method setTotalCost_1($totalCost is copy) {
        $!jf_totalCostP = $totalCost;
    }
    method setCalculatedTotalCost_0() {
        $!jf_totalCostP = JR.i64($!jf_costFromStartP + $!jf_costToEndP);
        if (($!jf_totalCostP > $!jf_pathFindingNodeCostInfoData.jf_MAX_NODE_COST)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Max Cost Exceeded'));
        }
    }
    method setCostFromStart_1($cost is copy) {
        $!jf_costFromStartP = $cost;
    }
    method addCostFromStart_1($cost is copy) {
        $!jf_costFromStartP = JR.i64($!jf_costFromStartP + $cost);
    }
    method compareTo_1($pathFindingNodeCostInfo is copy) {
        if (($!jf_totalCostP < $pathFindingNodeCostInfo.jf_totalCostP)) {
            return JR.i32(-1);
        } elsif (($!jf_totalCostP > $pathFindingNodeCostInfo.jf_totalCostP)) {
            return 1;
        }
        return 0;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(JR.getClass(self).getName_0());
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_COLON_SEP);
        $stringBuffer.append_1('CostFromStart: ');
        $stringBuffer.appendlong_1($!jf_costFromStartP);
        $stringBuffer.append_1(' CostToEnd: ');
        $stringBuffer.appendlong_1($!jf_costToEndP);
        $stringBuffer.append_1(' TotalCost: ');
        $stringBuffer.appendlong_1($!jf_totalCostP);
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfo', org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfo);

