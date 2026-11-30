# Generated Code Do Not Modify
# package org.allbinary.game.layer.geological.resources
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactoryInitVisitorInterface;
my $jci_GeologicalGeographicMapCellPositionFactoryInitVisitor;

class org::allbinary::game::layer::geological::resources::GeologicalGeographicMapCellPositionFactoryInitVisitor is java::lang::Object does org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactoryInitVisitorInterface {

    submethod TWEAK() { $jci_GeologicalGeographicMapCellPositionFactoryInitVisitor or org::allbinary::game::layer::geological::resources::GeologicalGeographicMapCellPositionFactoryInitVisitor.jclinit; }

    method jclinit() {
        return if $jci_GeologicalGeographicMapCellPositionFactoryInitVisitor;
        $jci_GeologicalGeographicMapCellPositionFactoryInitVisitor = True;
    }

    method initFields_GeologicalGeographicMapCellPositionFactoryInitVisitor() {
        self;
    }

    method jinit_GeologicalGeographicMapCellPositionFactoryInitVisitor_0() {
        self.jinit_Object_0();
        self.initFields_GeologicalGeographicMapCellPositionFactoryInitVisitor();
        self;
    }
    method visit_2($tiledLayer is copy, $cellPosition is copy) {
        my $geologicalGeographicMapCellPosition = ($cellPosition);
        $geologicalGeographicMapCellPosition.getGeologicalResource_0().init_0();
    }
}


JR.register('org::allbinary::game::layer::geological::resources::GeologicalGeographicMapCellPositionFactoryInitVisitor', org::allbinary::game::layer::geological::resources::GeologicalGeographicMapCellPositionFactoryInitVisitor);

