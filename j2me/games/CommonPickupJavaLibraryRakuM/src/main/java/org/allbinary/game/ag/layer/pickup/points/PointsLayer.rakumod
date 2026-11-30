# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup.points
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::AllBinaryLayer;
my $jci_PointsLayer;

class org::allbinary::game::ag::layer::pickup::points::PointsLayer is org::allbinary::layer::AllBinaryLayer {
    has $.jf_points is rw = 0;

    submethod TWEAK() { $jci_PointsLayer or org::allbinary::game::ag::layer::pickup::points::PointsLayer.jclinit; }

    method jclinit() {
        return if $jci_PointsLayer;
        $jci_PointsLayer = True;
        org::allbinary::layer::AllBinaryLayer.jclinit;
    }

    method initFields_PointsLayer() {
        self;
    }
    method jinit_PointsLayer_1($points is copy) {
        self.jinit_AllBinaryLayer_3(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::graphics::Rectangle').new.jinit_Rectangle_3(JR.c('org::allbinary::graphics::PointFactory').getInstance_0().jf_ZERO_ZERO, 0, 0), JR.c('org::allbinary::view::ViewPosition').getInstanceD_0());
        self.initFields_PointsLayer();
        $!jf_points = $points;
        self;
    }
    method paint_1($graphics is copy) {
    }
    method visit_1($scoreableInterface is copy) {
        $scoreableInterface.addPoints_1($!jf_points);
    }
}


JR.register('org::allbinary::game::ag::layer::pickup::points::PointsLayer', org::allbinary::game::ag::layer::pickup::points::PointsLayer);

