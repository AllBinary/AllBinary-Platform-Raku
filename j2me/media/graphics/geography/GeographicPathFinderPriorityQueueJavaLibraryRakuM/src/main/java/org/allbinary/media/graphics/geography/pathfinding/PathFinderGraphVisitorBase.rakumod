# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
use v6.d;
need JR;
need java::lang::Object;
my $jci_PathFinderGraphVisitorBase;

class org::allbinary::media::graphics::geography::pathfinding::PathFinderGraphVisitorBase is java::lang::Object {

    submethod TWEAK() { $jci_PathFinderGraphVisitorBase or org::allbinary::media::graphics::geography::pathfinding::PathFinderGraphVisitorBase.jclinit; }

    method jclinit() {
        return if $jci_PathFinderGraphVisitorBase;
        $jci_PathFinderGraphVisitorBase = True;
    }

    method initFields_PathFinderGraphVisitorBase() {
        self;
    }

    method jinit_PathFinderGraphVisitorBase_0() {
        self.jinit_Object_0();
        self.initFields_PathFinderGraphVisitorBase();
        self;
    }
    method visit_3($graph is copy, $startPathFindingNodeList is copy, $endPathFindingNodeList is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method fixPath_3($startPathFindingNodeList is copy, $endPathFindingNodeList is copy, $pathList is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method isValid_1($graphPath is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getInvalidReason_1($graphPath is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::media::graphics::geography::pathfinding::PathFinderGraphVisitorBase', org::allbinary::media::graphics::geography::pathfinding::PathFinderGraphVisitorBase);

