# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup.life
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::AllBinaryLayerFactoryInterface;
my $jci_LifeLayerFactory;

class org::allbinary::game::ag::layer::pickup::life::LifeLayerFactory is java::lang::Object does org::allbinary::layer::AllBinaryLayerFactoryInterface {

    submethod TWEAK() { $jci_LifeLayerFactory or org::allbinary::game::ag::layer::pickup::life::LifeLayerFactory.jclinit; }

    method jclinit() {
        return if $jci_LifeLayerFactory;
        $jci_LifeLayerFactory = True;
    }

    method initFields_LifeLayerFactory() {
        self;
    }

    method jinit_LifeLayerFactory_0() {
        self.jinit_Object_0();
        self.initFields_LifeLayerFactory();
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::game::ag::layer::pickup::life::LifeLayer').new.jinit_LifeLayer_0();
    }
}


JR.register('org::allbinary::game::ag::layer::pickup::life::LifeLayerFactory', org::allbinary::game::ag::layer::pickup::life::LifeLayerFactory);

