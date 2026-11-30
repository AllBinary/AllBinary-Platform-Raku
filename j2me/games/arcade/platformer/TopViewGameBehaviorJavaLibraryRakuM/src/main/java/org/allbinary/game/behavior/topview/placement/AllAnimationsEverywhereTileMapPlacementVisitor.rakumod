# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview.placement
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::behavior::topview::placement::TileMapPlacementVisitor;
my $jci_AllAnimationsEverywhereTileMapPlacementVisitor;

class org::allbinary::game::behavior::topview::placement::AllAnimationsEverywhereTileMapPlacementVisitor is org::allbinary::game::behavior::topview::placement::TileMapPlacementVisitor {

    submethod TWEAK() { $jci_AllAnimationsEverywhereTileMapPlacementVisitor or org::allbinary::game::behavior::topview::placement::AllAnimationsEverywhereTileMapPlacementVisitor.jclinit; }

    method jclinit() {
        return if $jci_AllAnimationsEverywhereTileMapPlacementVisitor;
        $jci_AllAnimationsEverywhereTileMapPlacementVisitor = True;
        org::allbinary::game::behavior::topview::placement::TileMapPlacementVisitor.jclinit;
    }

    method initFields_AllAnimationsEverywhereTileMapPlacementVisitor() {
        self;
    }

    method jinit_AllAnimationsEverywhereTileMapPlacementVisitor_0() {
        self.jinit_TileMapPlacementVisitor_0();
        self.initFields_AllAnimationsEverywhereTileMapPlacementVisitor();
        self;
    }
    method visit_2($lastMap is copy, $mapData is copy) {
        my $size = $mapData.elems;
        my $size2 = JR.i32($mapData[0].elems - 7);
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            {
                my $index2 = 0;
                loop (; ($index2 < $size2); $index2 = JR.i32($index2 + 7)) {
                $mapData[$index][$index2] = 1;
                $mapData[$index][JR.i32($index2 + 1)] = 17;
                $mapData[$index][JR.i32($index2 + 2)] = 33;
                $mapData[$index][JR.i32($index2 + 3)] = 49;
                $mapData[$index][JR.i32($index2 + 4)] = 65;
                $mapData[$index][JR.i32($index2 + 5)] = 81;
                $mapData[$index][JR.i32($index2 + 6)] = 97;
            }
            }
        }
        }
    }
}


JR.register('org::allbinary::game::behavior::topview::placement::AllAnimationsEverywhereTileMapPlacementVisitor', org::allbinary::game::behavior::topview::placement::AllAnimationsEverywhereTileMapPlacementVisitor);

