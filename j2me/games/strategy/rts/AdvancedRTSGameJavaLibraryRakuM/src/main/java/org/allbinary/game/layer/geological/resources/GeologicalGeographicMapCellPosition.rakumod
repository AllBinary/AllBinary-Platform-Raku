# Generated Code Do Not Modify
# package org.allbinary.game.layer.geological.resources
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::GeographicMapCellPosition;
my $jci_GeologicalGeographicMapCellPosition;

class org::allbinary::game::layer::geological::resources::GeologicalGeographicMapCellPosition is org::allbinary::media::graphics::geography::map::GeographicMapCellPosition {
    has $.jf_geologicalResource is rw = Any;

    submethod TWEAK() { $jci_GeologicalGeographicMapCellPosition or org::allbinary::game::layer::geological::resources::GeologicalGeographicMapCellPosition.jclinit; }

    method jclinit() {
        return if $jci_GeologicalGeographicMapCellPosition;
        $jci_GeologicalGeographicMapCellPosition = True;
        org::allbinary::media::graphics::geography::map::GeographicMapCellPosition.jclinit;
    }

    method initFields_GeologicalGeographicMapCellPosition() {
        self;
    }
    method jinit_GeologicalGeographicMapCellPosition_7($column is copy, $row is copy, $columns is copy, $rows is copy, $width is copy, $height is copy, $geologicalResource is copy) {
        self.jinit_GeographicMapCellPosition_6($column, $row, $columns, $rows, $width, $height);
        self.initFields_GeologicalGeographicMapCellPosition();
        $!jf_geologicalResource = $geologicalResource;
        self;
    }
    method getGeologicalResource_0() {
        return $!jf_geologicalResource;
    }
}


JR.register('org::allbinary::game::layer::geological::resources::GeologicalGeographicMapCellPosition', org::allbinary::game::layer::geological::resources::GeologicalGeographicMapCellPosition);

