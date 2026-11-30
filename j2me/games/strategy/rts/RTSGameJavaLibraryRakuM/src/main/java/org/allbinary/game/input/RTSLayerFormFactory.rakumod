# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::RTSLayerFormFactoryInterface;
my $jci_RTSLayerFormFactory;

class org::allbinary::game::input::RTSLayerFormFactory is java::lang::Object does org::allbinary::game::input::RTSLayerFormFactoryInterface {

    submethod TWEAK() { $jci_RTSLayerFormFactory or org::allbinary::game::input::RTSLayerFormFactory.jclinit; }

    method jclinit() {
        return if $jci_RTSLayerFormFactory;
        $jci_RTSLayerFormFactory = True;
    }

    method initFields_RTSLayerFormFactory() {
        self;
    }

    method jinit_RTSLayerFormFactory_0() {
        self.jinit_Object_0();
        self.initFields_RTSLayerFormFactory();
        self;
    }
    method getInstance_1($rtsLayer is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::game::input::RTSLayerFormFactory', org::allbinary::game::input::RTSLayerFormFactory);

