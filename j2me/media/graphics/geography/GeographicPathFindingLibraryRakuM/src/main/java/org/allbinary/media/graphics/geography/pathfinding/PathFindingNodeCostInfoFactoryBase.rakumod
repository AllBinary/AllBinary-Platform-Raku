# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryBaseInterface;
my $jci_PathFindingNodeCostInfoFactoryBase;
my $jsf_PathFindingNodeCostInfoFactoryBase__NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE = Any;

class org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryBase is java::lang::Object does org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryBaseInterface {

    submethod TWEAK() { $jci_PathFindingNodeCostInfoFactoryBase or org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryBase.jclinit; }

    method jclinit() {
        return if $jci_PathFindingNodeCostInfoFactoryBase;
        $jci_PathFindingNodeCostInfoFactoryBase = True;
        $jsf_PathFindingNodeCostInfoFactoryBase__NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE = JR.c('org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryBase').new.jinit_PathFindingNodeCostInfoFactoryBase_0();
    }
    method jsget_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE() is rw { $jci_PathFindingNodeCostInfoFactoryBase or org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryBase.jclinit; $jsf_PathFindingNodeCostInfoFactoryBase__NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE }

    method initFields_PathFindingNodeCostInfoFactoryBase() {
        self;
    }

    method jinit_PathFindingNodeCostInfoFactoryBase_0() {
        self.jinit_Object_0();
        self.initFields_PathFindingNodeCostInfoFactoryBase();
        self;
    }
    method create_5($geographicMapInterface is copy, $comingFromGeographicMapCellPosition is copy, $geographicMapCellPosition is copy, $costFromStart is copy, $costToEnd is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getTotalCost_3($geographicMapInterface is copy, $comingFromGeographicMapCellPosition is copy, $geographicMapCellPosition is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryBase', org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryBase);

