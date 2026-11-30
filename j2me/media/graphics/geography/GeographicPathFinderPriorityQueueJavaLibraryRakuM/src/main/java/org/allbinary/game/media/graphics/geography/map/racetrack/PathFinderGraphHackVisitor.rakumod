# Generated Code Do Not Modify
# package org.allbinary.game.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::media::graphics::geography::map::racetrack::BasePathFinderGraphVisitor;
my $jci_PathFinderGraphHackVisitor;

class org::allbinary::game::media::graphics::geography::map::racetrack::PathFinderGraphHackVisitor is org::allbinary::game::media::graphics::geography::map::racetrack::BasePathFinderGraphVisitor {

    submethod TWEAK() { $jci_PathFinderGraphHackVisitor or org::allbinary::game::media::graphics::geography::map::racetrack::PathFinderGraphHackVisitor.jclinit; }

    method jclinit() {
        return if $jci_PathFinderGraphHackVisitor;
        $jci_PathFinderGraphHackVisitor = True;
        org::allbinary::game::media::graphics::geography::map::racetrack::BasePathFinderGraphVisitor.jclinit;
    }

    method initFields_PathFinderGraphHackVisitor() {
        self;
    }
    method jinit_PathFinderGraphHackVisitor_4($geographicMapInterface is copy, $edgeMinimum is copy, $minPathWeight is copy, $maxPathWeight is copy) {
        self.jinit_BasePathFinderGraphVisitor_4($geographicMapInterface, $edgeMinimum, $minPathWeight, $maxPathWeight);
        self.initFields_PathFinderGraphHackVisitor();
        self;
    }
    multi method visit_3($graph is copy, $startPathFindingNodeList is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::util::BasicArrayList')) }, $endPathFindingNodeList is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::util::BasicArrayList')) }) {
        self.fixStart_2($graph, $startPathFindingNodeList);
        self.fixEnd_2($graph, $endPathFindingNodeList);
        self.fixOverPassEdges_1($graph);
    }
    method fixStart_2($graph is copy, $startPathFindingNodeList is copy) {
    }
    method fixEnd_2($graph is copy, $endPathFindingNodeList is copy) {
    }
    method fixOverPassEdges_1($graph is copy) {
    }
    method fixPath_3($startPathFindingNodeList is copy, $endPathFindingNodeList is copy, $pathList is copy) {
    }
    method removeOverPassEdges_1($pathList is copy) {
    }
    multi method isValid_1($graphPath is copy) {
        return False;
    }
}


JR.register('org::allbinary::game::media::graphics::geography::map::racetrack::PathFinderGraphHackVisitor', org::allbinary::game::media::graphics::geography::map::racetrack::PathFinderGraphHackVisitor);

