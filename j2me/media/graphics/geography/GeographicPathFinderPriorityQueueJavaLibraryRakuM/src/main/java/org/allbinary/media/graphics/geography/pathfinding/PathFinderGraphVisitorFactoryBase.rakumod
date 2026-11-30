# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
use v6.d;
need JR;
need java::lang::Object;
my $jci_PathFinderGraphVisitorFactoryBase;

class org::allbinary::media::graphics::geography::pathfinding::PathFinderGraphVisitorFactoryBase is java::lang::Object {

    submethod TWEAK() { $jci_PathFinderGraphVisitorFactoryBase or org::allbinary::media::graphics::geography::pathfinding::PathFinderGraphVisitorFactoryBase.jclinit; }

    method jclinit() {
        return if $jci_PathFinderGraphVisitorFactoryBase;
        $jci_PathFinderGraphVisitorFactoryBase = True;
    }

    method initFields_PathFinderGraphVisitorFactoryBase() {
        self;
    }

    method jinit_PathFinderGraphVisitorFactoryBase_0() {
        self.jinit_Object_0();
        self.initFields_PathFinderGraphVisitorFactoryBase();
        self;
    }
    method getInstance_1($geographicMapInterface is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::media::graphics::geography::pathfinding::PathFinderGraphVisitorFactoryBase', org::allbinary::media::graphics::geography::pathfinding::PathFinderGraphVisitorFactoryBase);

