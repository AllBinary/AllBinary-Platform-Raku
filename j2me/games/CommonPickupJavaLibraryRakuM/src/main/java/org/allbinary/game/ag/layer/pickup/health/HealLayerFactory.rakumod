# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup.health
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::AllBinaryLayerFactoryInterface;
my $jci_HealLayerFactory;

class org::allbinary::game::ag::layer::pickup::health::HealLayerFactory is java::lang::Object does org::allbinary::layer::AllBinaryLayerFactoryInterface {

    submethod TWEAK() { $jci_HealLayerFactory or org::allbinary::game::ag::layer::pickup::health::HealLayerFactory.jclinit; }

    method jclinit() {
        return if $jci_HealLayerFactory;
        $jci_HealLayerFactory = True;
    }

    method initFields_HealLayerFactory() {
        self;
    }

    method jinit_HealLayerFactory_0() {
        self.jinit_Object_0();
        self.initFields_HealLayerFactory();
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::game::ag::layer::pickup::health::HealLayer').new.jinit_HealLayer_0();
    }
}


JR.register('org::allbinary::game::ag::layer::pickup::health::HealLayerFactory', org::allbinary::game::ag::layer::pickup::health::HealLayerFactory);

