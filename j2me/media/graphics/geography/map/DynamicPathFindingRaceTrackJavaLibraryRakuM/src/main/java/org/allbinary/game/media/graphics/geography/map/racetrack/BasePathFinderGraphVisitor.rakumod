# Generated Code Do Not Modify
# package org.allbinary.game.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::pathfinding::PathFinderGraphVisitorBase;
my $jci_BasePathFinderGraphVisitor;

class org::allbinary::game::media::graphics::geography::map::racetrack::BasePathFinderGraphVisitor is org::allbinary::media::graphics::geography::pathfinding::PathFinderGraphVisitorBase {
    has $.jf_geographicMapInterface is rw = Any;
    has $.jf_edgeMinimum is rw = 0;
    has $.jf_minPathWeight is rw = 0;
    has $.jf_maxPathWeight is rw = 0;

    submethod TWEAK() { $jci_BasePathFinderGraphVisitor or org::allbinary::game::media::graphics::geography::map::racetrack::BasePathFinderGraphVisitor.jclinit; }

    method jclinit() {
        return if $jci_BasePathFinderGraphVisitor;
        $jci_BasePathFinderGraphVisitor = True;
        org::allbinary::media::graphics::geography::pathfinding::PathFinderGraphVisitorBase.jclinit;
    }

    method initFields_BasePathFinderGraphVisitor() {
        self;
    }
    method jinit_BasePathFinderGraphVisitor_4($geographicMapInterface is copy, $edgeMinimum is copy, $minPathWeight is copy, $maxPathWeight is copy) {
        self.jinit_PathFinderGraphVisitorBase_0();
        self.initFields_BasePathFinderGraphVisitor();
        $!jf_geographicMapInterface = $geographicMapInterface;
        $!jf_edgeMinimum = $edgeMinimum;
        $!jf_minPathWeight = $minPathWeight;
        $!jf_maxPathWeight = $maxPathWeight;
        self;
    }
    multi method visit_3($graph is copy where { !.defined || JR.instanceOf($_, JR.c('org::jgrapht::graph::SimpleWeightedGraph')) }, $startPathFindingNodeList is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::util::BasicArrayList')) }, $endPathFindingNodeList is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::util::BasicArrayList')) }) {
    }
    method fixPath_3($startPathFindingNodeList is copy, $endPathFindingNodeList is copy, $pathList is copy) {
        {
            my $index = JR.i32($startPathFindingNodeList.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $startPathFindingNode = $startPathFindingNodeList.get_1($index);
            $pathList.remove_1($startPathFindingNode.jf_geographicMapCellPosition);
            $pathList.addAt_2(0, $startPathFindingNode.jf_geographicMapCellPosition);
        }
        }
    }
    multi method isValid_1($graphPath is copy where { !.defined || JR.instanceOf($_, JR.c('org::jgrapht::GraphPath')) }) {
        if (((($graphPath.getEdgeList_0().size_0() > $!jf_edgeMinimum) && ($graphPath.getWeight_0() < $!jf_maxPathWeight)) && ($graphPath.getWeight_0() > $!jf_minPathWeight))) {
            return True;
        } else {
            return False;
        }
    }
    multi method getInvalidReason_1($graphPath is copy where { !.defined || JR.instanceOf($_, JR.c('org::jgrapht::GraphPath')) }) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        if (($graphPath.getEdgeList_0().size_0() < $!jf_edgeMinimum)) {
            $stringBuffer.append_1((JR.s('Ignoring Small: ') ~ JR.str($graphPath.getEdgeList_0().size_0())));
        }
        if (($graphPath.getWeight_0() <= $!jf_minPathWeight)) {
            $stringBuffer.append_1((JR.s(' Low Weighted Path: ') ~ JR.str($graphPath.getWeight_0())));
        }
        if (($graphPath.getWeight_0() >= $!jf_maxPathWeight)) {
            $stringBuffer.append_1((JR.s(' To High Weighted Path: ') ~ JR.str($graphPath.getWeight_0())));
        }
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::game::media::graphics::geography::map::racetrack::BasePathFinderGraphVisitor', org::allbinary::game::media::graphics::geography::map::racetrack::BasePathFinderGraphVisitor);

