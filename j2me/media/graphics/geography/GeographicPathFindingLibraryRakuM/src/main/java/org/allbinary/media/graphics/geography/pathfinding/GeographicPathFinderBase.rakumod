# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
use v6.d;
need JR;
need java::lang::Object;
my $jci_GeographicPathFinderBase;
my $jsf_GeographicPathFinderBase__NULL_GEOGRAPHIC_PATH_FINDER_BASE = Any;

class org::allbinary::media::graphics::geography::pathfinding::GeographicPathFinderBase is java::lang::Object {
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_GeographicPathFinderBase or org::allbinary::media::graphics::geography::pathfinding::GeographicPathFinderBase.jclinit; }

    method jclinit() {
        return if $jci_GeographicPathFinderBase;
        $jci_GeographicPathFinderBase = True;
        $jsf_GeographicPathFinderBase__NULL_GEOGRAPHIC_PATH_FINDER_BASE = JR.c('org::allbinary::media::graphics::geography::pathfinding::GeographicPathFinderBase').new.jinit_GeographicPathFinderBase_0();
    }
    method jsget_NULL_GEOGRAPHIC_PATH_FINDER_BASE() is rw { $jci_GeographicPathFinderBase or org::allbinary::media::graphics::geography::pathfinding::GeographicPathFinderBase.jclinit; $jsf_GeographicPathFinderBase__NULL_GEOGRAPHIC_PATH_FINDER_BASE }

    method initFields_GeographicPathFinderBase() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }

    method jinit_GeographicPathFinderBase_0() {
        self.jinit_Object_0();
        self.initFields_GeographicPathFinderBase();
        self;
    }
    method searchTotalPath_3($startPathFindingNodeList is copy, $endPathFindingNodeList is copy, $totalPaths is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method searchTotalPathN_4($startPathFindingNodeList is copy, $endPathFindingNodeList is copy, $totalPaths is copy, $multipassState is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::media::graphics::geography::pathfinding::GeographicPathFinderBase', org::allbinary::media::graphics::geography::pathfinding::GeographicPathFinderBase);

