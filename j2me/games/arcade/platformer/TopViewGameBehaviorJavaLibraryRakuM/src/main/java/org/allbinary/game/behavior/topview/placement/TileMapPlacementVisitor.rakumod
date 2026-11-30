# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview.placement
use v6.d;
need JR;
need java::lang::Object;
my $jci_TileMapPlacementVisitor;

class org::allbinary::game::behavior::topview::placement::TileMapPlacementVisitor is java::lang::Object {

    submethod TWEAK() { $jci_TileMapPlacementVisitor or org::allbinary::game::behavior::topview::placement::TileMapPlacementVisitor.jclinit; }

    method jclinit() {
        return if $jci_TileMapPlacementVisitor;
        $jci_TileMapPlacementVisitor = True;
    }

    method initFields_TileMapPlacementVisitor() {
        self;
    }

    method jinit_TileMapPlacementVisitor_0() {
        self.jinit_Object_0();
        self.initFields_TileMapPlacementVisitor();
        self;
    }
    method visit_2($lastMap is copy, $mapData is copy) {
    }
}


JR.register('org::allbinary::game::behavior::topview::placement::TileMapPlacementVisitor', org::allbinary::game::behavior::topview::placement::TileMapPlacementVisitor);

