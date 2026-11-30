# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup.life
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::AllBinaryLayer;
need org::allbinary::game::ag::life::LifeVisitorInterface;
my $jci_LifeLayer;

class org::allbinary::game::ag::layer::pickup::life::LifeLayer is org::allbinary::layer::AllBinaryLayer does org::allbinary::game::ag::life::LifeVisitorInterface {

    submethod TWEAK() { $jci_LifeLayer or org::allbinary::game::ag::layer::pickup::life::LifeLayer.jclinit; }

    method jclinit() {
        return if $jci_LifeLayer;
        $jci_LifeLayer = True;
        org::allbinary::layer::AllBinaryLayer.jclinit;
    }

    method initFields_LifeLayer() {
        self;
    }
    method jinit_LifeLayer_0() {
        self.jinit_AllBinaryLayer_3(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::graphics::Rectangle').new.jinit_Rectangle_3(JR.c('org::allbinary::graphics::PointFactory').getInstance_0().jf_ZERO_ZERO, 0, 0), JR.c('org::allbinary::view::ViewPosition').getInstanceD_0());
        self.initFields_LifeLayer();
        self;
    }
    method paint_1($graphics is copy) {
    }
    method visit_1($lifeInterface is copy) {
        $lifeInterface.add_1(JR.i16(1));
    }
}


JR.register('org::allbinary::game::ag::layer::pickup::life::LifeLayer', org::allbinary::game::ag::layer::pickup::life::LifeLayer);

