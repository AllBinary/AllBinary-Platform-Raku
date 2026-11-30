# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.weapon.mine
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::AllBinaryLayerFactoryInterface;
my $jci_MineLayerFactory;

class org::allbinary::game::ag::layer::weapon::mine::MineLayerFactory is java::lang::Object does org::allbinary::layer::AllBinaryLayerFactoryInterface {
    has $.jf_viewPositionFactoryInterface is rw = Any;

    submethod TWEAK() { $jci_MineLayerFactory or org::allbinary::game::ag::layer::weapon::mine::MineLayerFactory.jclinit; }

    method jclinit() {
        return if $jci_MineLayerFactory;
        $jci_MineLayerFactory = True;
    }

    method initFields_MineLayerFactory() {
        self;
    }
    method jinit_MineLayerFactory_1($viewPositionFactoryInterface is copy) {
        self.jinit_Object_0();
        self.initFields_MineLayerFactory();
        $!jf_viewPositionFactoryInterface = $viewPositionFactoryInterface;
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::game::ag::layer::weapon::mine::MineLayer').new.jinit_MineLayer_1($!jf_viewPositionFactoryInterface.getInstance_0());
    }
}


JR.register('org::allbinary::game::ag::layer::weapon::mine::MineLayerFactory', org::allbinary::game::ag::layer::weapon::mine::MineLayerFactory);

