# Generated Code Do Not Modify
# package org.allbinary.game.layer.pickup
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactory;
need org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryInterface;
my $jci_CountedPickedUpLayerInterfaceFactory;
my $jsf_CountedPickedUpLayerInterfaceFactory__NULL_COUNTED_PICKUP_LAYER_FACTORY = Any;

class org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory is org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactory does org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryInterface {
    has $.jf_id is rw = 0;

    submethod TWEAK() { $jci_CountedPickedUpLayerInterfaceFactory or org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_CountedPickedUpLayerInterfaceFactory;
        $jci_CountedPickedUpLayerInterfaceFactory = True;
        org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactory.jclinit;
        $jsf_CountedPickedUpLayerInterfaceFactory__NULL_COUNTED_PICKUP_LAYER_FACTORY = JR.c('org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory').new.jinit_CountedPickedUpLayerInterfaceFactory_3(JR.c('org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory').getInstance_0().jf_NONE, JR.c('org::allbinary::game::layer::pickup::IconLayer').jsget_NULL_ICON_LAYER, JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0().getInstance_1(0));
    }
    method jsget_NULL_COUNTED_PICKUP_LAYER_FACTORY() is rw { $jci_CountedPickedUpLayerInterfaceFactory or org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory.jclinit; $jsf_CountedPickedUpLayerInterfaceFactory__NULL_COUNTED_PICKUP_LAYER_FACTORY }

    method initFields_CountedPickedUpLayerInterfaceFactory() {
        self;
    }
    method jinit_CountedPickedUpLayerInterfaceFactory_3($pickeUpLayerType is copy, $iconLayer is copy, $animationInterface is copy) {
        self.jinit_PickedUpLayerInterfaceFactory_3($pickeUpLayerType, $iconLayer, $animationInterface);
        self.initFields_CountedPickedUpLayerInterfaceFactory();
        my $list = JR.c('org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryPool').getInstance_0().getList_0();
        $!jf_id = $list.size_0();
        $list.add_1(self);
        self;
    }
    method getNextInstance_4($hashtable is copy, $x is copy, $y is copy, $z is copy) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_NOT_IMPLEMENTED));
    }
    method getTotal_0() {
        return JR.i32(-1);
    }
    method getId_0() {
        return $!jf_id;
    }
}


JR.register('org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory', org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory);

