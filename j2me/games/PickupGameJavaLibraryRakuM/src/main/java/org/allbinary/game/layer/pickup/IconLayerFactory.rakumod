# Generated Code Do Not Modify
# package org.allbinary.game.layer.pickup
use v6.d;
need JR;
need java::lang::Object;
my $jci_IconLayerFactory;

class org::allbinary::game::layer::pickup::IconLayerFactory is java::lang::Object {

    submethod TWEAK() { $jci_IconLayerFactory or org::allbinary::game::layer::pickup::IconLayerFactory.jclinit; }

    method jclinit() {
        return if $jci_IconLayerFactory;
        $jci_IconLayerFactory = True;
    }

    method initFields_IconLayerFactory() {
        self;
    }

    method jinit_IconLayerFactory_0() {
        self.jinit_Object_0();
        self.initFields_IconLayerFactory();
        self;
    }
    method getInstance_3($animationInterface is copy, $width is copy, $height is copy) {
        $jci_IconLayerFactory or org::allbinary::game::layer::pickup::IconLayerFactory.jclinit;
        return JR.c('org::allbinary::game::layer::pickup::IconLayer').new.jinit_IconLayer_3($animationInterface, $width, $height);
    }
}


JR.register('org::allbinary::game::layer::pickup::IconLayerFactory', org::allbinary::game::layer::pickup::IconLayerFactory);

