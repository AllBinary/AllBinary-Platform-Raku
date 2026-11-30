# Generated Code Do Not Modify
# package org.allbinary.game.layer.drop
use v6.d;
need JR;
need java::lang::Object;
my $jci_DropLayerFactory;
my $jsf_DropLayerFactory__DROP_LAYER_FACTORY = Any;

class org::allbinary::game::layer::drop::DropLayerFactory is java::lang::Object {
    has $.jf_list is rw = Any;
    has $.jf_basicArrayListUtil is rw = Any;

    submethod TWEAK() { $jci_DropLayerFactory or org::allbinary::game::layer::drop::DropLayerFactory.jclinit; }

    method jclinit() {
        return if $jci_DropLayerFactory;
        $jci_DropLayerFactory = True;
        $jsf_DropLayerFactory__DROP_LAYER_FACTORY = JR.c('org::allbinary::game::layer::drop::DropLayerFactory').new.jinit_DropLayerFactory_0();
    }
    method jsget_DROP_LAYER_FACTORY() is rw { $jci_DropLayerFactory or org::allbinary::game::layer::drop::DropLayerFactory.jclinit; $jsf_DropLayerFactory__DROP_LAYER_FACTORY }

    method initFields_DropLayerFactory() {
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_basicArrayListUtil = JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0();
        self;
    }
    method jinit_DropLayerFactory_0() {
        self.jinit_Object_0();
        self.initFields_DropLayerFactory();
        self;
    }
    method clear_0() {
        $!jf_list.clear_0();
    }
    method getInstance_0() {
        $jci_DropLayerFactory or org::allbinary::game::layer::drop::DropLayerFactory.jclinit;
        return $jsf_DropLayerFactory__DROP_LAYER_FACTORY;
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
    method getList_0() {
        return $!jf_list;
    }
}


JR.register('org::allbinary::game::layer::drop::DropLayerFactory', org::allbinary::game::layer::drop::DropLayerFactory);

