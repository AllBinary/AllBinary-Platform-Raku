# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryBaseInterface;
my $jci_PathFindingNodeCostInfoFactoryInterface;

role org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryInterface does org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryBaseInterface {
}

class org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_PathFindingNodeCostInfoFactoryInterface;
        $jci_PathFindingNodeCostInfoFactoryInterface = True;
    }
    
    
    
}


JR.register('org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryInterface', org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryInterface);
JR.register('org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryInterface_jstatics', org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryInterface_jstatics);
#jdeclare: getInstance_4 getInstance_2 getTotalCost_2

