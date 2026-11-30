# Generated Code Do Not Modify
# package org.allbinary.game.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::pathfinding::PathFinderGraphVisitorFactoryBase;
my $jci_PathFinderGraphHackVisitorFactory;

class org::allbinary::game::media::graphics::geography::map::racetrack::PathFinderGraphHackVisitorFactory is org::allbinary::media::graphics::geography::pathfinding::PathFinderGraphVisitorFactoryBase {
    has $.jf_edgeMinimum is rw = 0;
    has $.jf_minPathWeight is rw = 0;
    has $.jf_maxPathWeight is rw = 0;

    submethod TWEAK() { $jci_PathFinderGraphHackVisitorFactory or org::allbinary::game::media::graphics::geography::map::racetrack::PathFinderGraphHackVisitorFactory.jclinit; }

    method jclinit() {
        return if $jci_PathFinderGraphHackVisitorFactory;
        $jci_PathFinderGraphHackVisitorFactory = True;
        org::allbinary::media::graphics::geography::pathfinding::PathFinderGraphVisitorFactoryBase.jclinit;
    }

    method initFields_PathFinderGraphHackVisitorFactory() {
        self;
    }
    method jinit_PathFinderGraphHackVisitorFactory_3($edgeMinimum is copy, $minPathWeight is copy, $maxPathWeight is copy) {
        self.jinit_PathFinderGraphVisitorFactoryBase_0();
        self.initFields_PathFinderGraphHackVisitorFactory();
        $!jf_edgeMinimum = $edgeMinimum;
        $!jf_minPathWeight = $minPathWeight;
        $!jf_maxPathWeight = $maxPathWeight;
        self;
    }
    method getInstance_1($geographicMapInterface is copy) {
        return JR.c('org::allbinary::game::media::graphics::geography::map::racetrack::PathFinderGraphHackVisitor').new.jinit_PathFinderGraphHackVisitor_4($geographicMapInterface, $!jf_edgeMinimum, $!jf_minPathWeight, $!jf_maxPathWeight);
    }
}


JR.register('org::allbinary::game::media::graphics::geography::map::racetrack::PathFinderGraphHackVisitorFactory', org::allbinary::game::media::graphics::geography::map::racetrack::PathFinderGraphHackVisitorFactory);

