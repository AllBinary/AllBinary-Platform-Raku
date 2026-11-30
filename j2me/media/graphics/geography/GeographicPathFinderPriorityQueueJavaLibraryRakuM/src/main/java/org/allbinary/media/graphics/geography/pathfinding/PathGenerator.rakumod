# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::pathfinding::PathGeneratorInterface;
my $jci_PathGenerator;
my $jsf_PathGenerator__SINGLETON = Any;

class org::allbinary::media::graphics::geography::pathfinding::PathGenerator is java::lang::Object does org::allbinary::media::graphics::geography::pathfinding::PathGeneratorInterface {

    submethod TWEAK() { $jci_PathGenerator or org::allbinary::media::graphics::geography::pathfinding::PathGenerator.jclinit; }

    method jclinit() {
        return if $jci_PathGenerator;
        $jci_PathGenerator = True;
        $jsf_PathGenerator__SINGLETON = JR.c('org::allbinary::media::graphics::geography::pathfinding::PathGenerator').new.jinit_PathGenerator_0();
    }
    method jsget_SINGLETON() is rw { $jci_PathGenerator or org::allbinary::media::graphics::geography::pathfinding::PathGenerator.jclinit; $jsf_PathGenerator__SINGLETON }

    method initFields_PathGenerator() {
        self;
    }
    method getInstance_0() {
        $jci_PathGenerator or org::allbinary::media::graphics::geography::pathfinding::PathGenerator.jclinit;
        return $jsf_PathGenerator__SINGLETON;
    }
    method jinit_PathGenerator_0() {
        self.jinit_Object_0();
        self.initFields_PathGenerator();
        self;
    }
    method init_2($geographicMapInterface is copy, $totalPaths is copy) {
    }
    method getInstanceNoCache_3($geographicMapInterface is copy, $pathFindingInfo is copy, $totalPaths is copy) {
        my $geographicMapCellPositionBasicArrayList = self.create_3($geographicMapInterface, $pathFindingInfo, $totalPaths);
        return $geographicMapCellPositionBasicArrayList;
    }
    method createList_4($geographicMapInterface is copy, $geographicMapCellHistory is copy, $pathFindingInfo is copy, $totalPaths is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method create_3($geographicMapInterface is copy, $pathFindingInfo is copy, $totalPaths is copy) {
        my $startPathFindingNodeList = $pathFindingInfo.getStartPathFindingNodeList_0();
        my $endPathFindingNodeList = $pathFindingInfo.getEndPathFindingNodeList_0();
        my $geographicPathFinderInterface = $pathFindingInfo.getPathFinder_0();
        my $geographicMapCellPositionBasicArrayList = $geographicPathFinderInterface.searchTotalPath_3($startPathFindingNodeList, $endPathFindingNodeList, $totalPaths);
        return $geographicMapCellPositionBasicArrayList;
    }
    method createN_4($geographicMapInterface is copy, $pathFindingInfo is copy, $totalPaths is copy, $multipassState is copy) {
        my $startPathFindingNodeList = $pathFindingInfo.getStartPathFindingNodeList_0();
        my $endPathFindingNodeList = $pathFindingInfo.getEndPathFindingNodeList_0();
        my $geographicPathFinderInterface = $pathFindingInfo.getPathFinder_0();
        my $geographicMapCellPositionBasicArrayList = $geographicPathFinderInterface.searchTotalPathN_4($startPathFindingNodeList, $endPathFindingNodeList, $totalPaths, $multipassState);
        return $geographicMapCellPositionBasicArrayList;
    }
    method isValid_2($pathList is copy, $geographicMapCellHistory is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::media::graphics::geography::pathfinding::PathGenerator', org::allbinary::media::graphics::geography::pathfinding::PathGenerator);

