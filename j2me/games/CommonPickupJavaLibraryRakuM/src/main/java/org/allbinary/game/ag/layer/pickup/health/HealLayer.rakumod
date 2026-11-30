# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup.health
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::AllBinaryLayer;
need org::allbinary::game::health::HealthVisitorInterface;
my $jci_HealLayer;

class org::allbinary::game::ag::layer::pickup::health::HealLayer is org::allbinary::layer::AllBinaryLayer does org::allbinary::game::health::HealthVisitorInterface {

    submethod TWEAK() { $jci_HealLayer or org::allbinary::game::ag::layer::pickup::health::HealLayer.jclinit; }

    method jclinit() {
        return if $jci_HealLayer;
        $jci_HealLayer = True;
        org::allbinary::layer::AllBinaryLayer.jclinit;
    }

    method initFields_HealLayer() {
        self;
    }
    method jinit_HealLayer_0() {
        self.jinit_AllBinaryLayer_3(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::graphics::Rectangle').new.jinit_Rectangle_3(JR.c('org::allbinary::graphics::PointFactory').getInstance_0().jf_ZERO_ZERO, 0, 0), JR.c('org::allbinary::view::ViewPosition').getInstanceD_0());
        self.initFields_HealLayer();
        self;
    }
    method paint_1($graphics is copy) {
    }
    method visit_1($healthInterface is copy) {
        if ($healthInterface.isAlive_0()) {
            $healthInterface.healMax_0();
        } else {
            self.jf_logUtil.putF_3('Heal attempt on dead: Does not currently occur', self, 'visit');
        }
    }
}


JR.register('org::allbinary::game::ag::layer::pickup::health::HealLayer', org::allbinary::game::ag::layer::pickup::health::HealLayer);

