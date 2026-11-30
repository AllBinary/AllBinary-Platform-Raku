# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup.points
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::AllBinaryLayerFactoryInterface;
my $jci_PointsLayerFactory;

class org::allbinary::game::ag::layer::pickup::points::PointsLayerFactory is java::lang::Object does org::allbinary::layer::AllBinaryLayerFactoryInterface {
    has $.jf_points is rw = 0;

    submethod TWEAK() { $jci_PointsLayerFactory or org::allbinary::game::ag::layer::pickup::points::PointsLayerFactory.jclinit; }

    method jclinit() {
        return if $jci_PointsLayerFactory;
        $jci_PointsLayerFactory = True;
    }

    method initFields_PointsLayerFactory() {
        self;
    }
    method jinit_PointsLayerFactory_1($points is copy) {
        self.jinit_Object_0();
        self.initFields_PointsLayerFactory();
        $!jf_points = $points;
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::game::ag::layer::pickup::points::PointsLayer').new.jinit_PointsLayer_1($!jf_points);
    }
}


JR.register('org::allbinary::game::ag::layer::pickup::points::PointsLayerFactory', org::allbinary::game::ag::layer::pickup::points::PointsLayerFactory);

