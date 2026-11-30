# Generated Code Do Not Modify
# package org.allbinary.game.layer.pickup
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactoryInterface;
my $jci_PickedUpLayerInterfaceFactoryBase;
my $jsf_PickedUpLayerInterfaceFactoryBase__NULL_PICKED_UP_LAYER_FACTORY_BASE = Any;

class org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactoryBase is java::lang::Object does org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactoryInterface {

    submethod TWEAK() { $jci_PickedUpLayerInterfaceFactoryBase or org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactoryBase.jclinit; }

    method jclinit() {
        return if $jci_PickedUpLayerInterfaceFactoryBase;
        $jci_PickedUpLayerInterfaceFactoryBase = True;
        $jsf_PickedUpLayerInterfaceFactoryBase__NULL_PICKED_UP_LAYER_FACTORY_BASE = JR.c('org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactoryBase').new.jinit_PickedUpLayerInterfaceFactoryBase_0();
    }
    method jsget_NULL_PICKED_UP_LAYER_FACTORY_BASE() is rw { $jci_PickedUpLayerInterfaceFactoryBase or org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactoryBase.jclinit; $jsf_PickedUpLayerInterfaceFactoryBase__NULL_PICKED_UP_LAYER_FACTORY_BASE }

    method initFields_PickedUpLayerInterfaceFactoryBase() {
        self;
    }

    method jinit_PickedUpLayerInterfaceFactoryBase_0() {
        self.jinit_Object_0();
        self.initFields_PickedUpLayerInterfaceFactoryBase();
        self;
    }
    method getIconLayer_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getAnimationInterface_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getPickedUpLayerType_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactoryBase', org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactoryBase);

