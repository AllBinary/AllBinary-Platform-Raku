# Generated Code Do Not Modify
# package org.allbinary.game.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::pathfinding::PathFinderGraphVisitorFactoryBase;
my $jci_SimplePathFinderGraphVisitorFactory;

class org::allbinary::game::media::graphics::geography::map::racetrack::SimplePathFinderGraphVisitorFactory is org::allbinary::media::graphics::geography::pathfinding::PathFinderGraphVisitorFactoryBase {
    has $.jf_edgeMinimum is rw = 0;
    has $.jf_minPathWeight is rw = 0;
    has $.jf_maxPathWeight is rw = 0;

    submethod TWEAK() { $jci_SimplePathFinderGraphVisitorFactory or org::allbinary::game::media::graphics::geography::map::racetrack::SimplePathFinderGraphVisitorFactory.jclinit; }

    method jclinit() {
        return if $jci_SimplePathFinderGraphVisitorFactory;
        $jci_SimplePathFinderGraphVisitorFactory = True;
        org::allbinary::media::graphics::geography::pathfinding::PathFinderGraphVisitorFactoryBase.jclinit;
    }

    method initFields_SimplePathFinderGraphVisitorFactory() {
        self;
    }
    method jinit_SimplePathFinderGraphVisitorFactory_3($edgeMinimum is copy, $minPathWeight is copy, $maxPathWeight is copy) {
        self.jinit_PathFinderGraphVisitorFactoryBase_0();
        self.initFields_SimplePathFinderGraphVisitorFactory();
        $!jf_edgeMinimum = $edgeMinimum;
        $!jf_minPathWeight = $minPathWeight;
        $!jf_maxPathWeight = $maxPathWeight;
        self;
    }
    method getInstance_1($geographicMapInterface is copy) {
        return JR.c('org::allbinary::game::media::graphics::geography::map::racetrack::BasePathFinderGraphVisitor').new.jinit_BasePathFinderGraphVisitor_4($geographicMapInterface, $!jf_edgeMinimum, $!jf_minPathWeight, $!jf_maxPathWeight);
    }
}


JR.register('org::allbinary::game::media::graphics::geography::map::racetrack::SimplePathFinderGraphVisitorFactory', org::allbinary::game::media::graphics::geography::map::racetrack::SimplePathFinderGraphVisitorFactory);

