# Generated Code Do Not Modify
# package org.allbinary.game.layer.drop
use v6.d;
need JR;
need java::lang::Object;
my $jci_PlacedLayerFactory;
my $jsf_PlacedLayerFactory__instance = Any;

class org::allbinary::game::layer::drop::PlacedLayerFactory is java::lang::Object {
    has $.jf_list is rw = Any;
    has $.jf_basicArrayListUtil is rw = Any;

    submethod TWEAK() { $jci_PlacedLayerFactory or org::allbinary::game::layer::drop::PlacedLayerFactory.jclinit; }

    method jclinit() {
        return if $jci_PlacedLayerFactory;
        $jci_PlacedLayerFactory = True;
        $jsf_PlacedLayerFactory__instance = JR.c('org::allbinary::game::layer::drop::PlacedLayerFactory').new.jinit_PlacedLayerFactory_0();
    }
    method jsget_instance() is rw { $jci_PlacedLayerFactory or org::allbinary::game::layer::drop::PlacedLayerFactory.jclinit; $jsf_PlacedLayerFactory__instance }

    method initFields_PlacedLayerFactory() {
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_basicArrayListUtil = JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0();
        self;
    }
    method jinit_PlacedLayerFactory_0() {
        self.jinit_Object_0();
        self.initFields_PlacedLayerFactory();
        self;
    }
    method clear_0() {
        $!jf_list.clear_0();
    }
    method getInstance_0() {
        $jci_PlacedLayerFactory or org::allbinary::game::layer::drop::PlacedLayerFactory.jclinit;
        return $jsf_PlacedLayerFactory__instance;
    }
    method getSize_0() {
        return $!jf_list.size_0();
    }
    method getRandomInstance_0() {
        return $!jf_basicArrayListUtil.getRandom_1($!jf_list);
    }
    method add_1($layerInterfaceFactoryInterface is copy) {
        $!jf_list.add_1($layerInterfaceFactoryInterface);
    }
}


JR.register('org::allbinary::game::layer::drop::PlacedLayerFactory', org::allbinary::game::layer::drop::PlacedLayerFactory);

