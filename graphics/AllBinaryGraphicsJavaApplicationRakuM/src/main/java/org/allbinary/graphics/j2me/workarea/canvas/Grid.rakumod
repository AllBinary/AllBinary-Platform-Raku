# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.canvas
use v6.d;
need JR;
need java::lang::Object;
my $jci_Grid;

class org::allbinary::graphics::j2me::workarea::canvas::Grid is java::lang::Object {
    has $.jf_grid is rw = Any;
    has $.jf_isGridOn is rw = False;
    has $.jf_isGridPossible is rw = False;
    has $.jf_zoom is rw = 0;
    has $.jf_isChanged is rw = False;

    submethod TWEAK() { $jci_Grid or org::allbinary::graphics::j2me::workarea::canvas::Grid.jclinit; }

    method jclinit() {
        return if $jci_Grid;
        $jci_Grid = True;
    }

    method initFields_Grid() {
        $!jf_isGridOn = True;
        $!jf_isGridPossible = False;
        $!jf_zoom = 3;
        $!jf_isChanged = True;
        self;
    }
    method jinit_Grid_0() {
        self.jinit_Object_0();
        self.initFields_Grid();
        self;
    }
    method jinit_Grid_1($grid is copy) {
        self.jinit_Object_0();
        self.initFields_Grid();
        $!jf_grid = $grid.jf_grid;
        self.showGrid_1($grid.jf_isGridOn);
        $!jf_isGridPossible = $grid.jf_isGridPossible;
        self.setZoom_1($grid.getZoom_0());
        self;
    }
    method isGridOn_0() {
        return $!jf_isGridOn;
    }
    method isGridPossible_0() {
        return $!jf_isGridPossible;
    }
    method getGrid_0() {
        return $!jf_grid;
    }
    method getZoom_0() {
        return $!jf_zoom;
    }
    method showGrid_1($value is copy) {
        $!jf_isGridOn = $value;
    }
    method setZoom_1($zoom is copy) {
        $!jf_zoom = $zoom;
        if (($!jf_zoom < 1)) {
            $zoom = 1;
        }
        $!jf_isChanged = True;
    }
}


JR.register('org::allbinary::graphics::j2me::workarea::canvas::Grid', org::allbinary::graphics::j2me::workarea::canvas::Grid);

