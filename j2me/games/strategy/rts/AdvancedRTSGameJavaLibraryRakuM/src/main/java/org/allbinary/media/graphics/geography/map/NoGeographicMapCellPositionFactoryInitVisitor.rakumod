# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactoryInitVisitorInterface;
my $jci_NoGeographicMapCellPositionFactoryInitVisitor;

class org::allbinary::media::graphics::geography::map::NoGeographicMapCellPositionFactoryInitVisitor is java::lang::Object does org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactoryInitVisitorInterface {

    submethod TWEAK() { $jci_NoGeographicMapCellPositionFactoryInitVisitor or org::allbinary::media::graphics::geography::map::NoGeographicMapCellPositionFactoryInitVisitor.jclinit; }

    method jclinit() {
        return if $jci_NoGeographicMapCellPositionFactoryInitVisitor;
        $jci_NoGeographicMapCellPositionFactoryInitVisitor = True;
    }

    method initFields_NoGeographicMapCellPositionFactoryInitVisitor() {
        self;
    }

    method jinit_NoGeographicMapCellPositionFactoryInitVisitor_0() {
        self.jinit_Object_0();
        self.initFields_NoGeographicMapCellPositionFactoryInitVisitor();
        self;
    }
    method visit_2($tiledLayer is copy, $cellPosition is copy) {
    }
}


JR.register('org::allbinary::media::graphics::geography::map::NoGeographicMapCellPositionFactoryInitVisitor', org::allbinary::media::graphics::geography::map::NoGeographicMapCellPositionFactoryInitVisitor);

