# Generated Code Do Not Modify
# package org.allbinary.game.layer.pickup
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::pickup::PickupBehaviorInterface;
my $jci_PickupBehavior;
my $jsf_PickupBehavior__NULL_PICKUP_BEHAVIOR = Any;

class org::allbinary::game::layer::pickup::PickupBehavior is java::lang::Object does org::allbinary::game::layer::pickup::PickupBehaviorInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_countedIndex is rw = 0;
    has $.jf_ownerLayerInterface is rw = Any;

    submethod TWEAK() { $jci_PickupBehavior or org::allbinary::game::layer::pickup::PickupBehavior.jclinit; }

    method jclinit() {
        return if $jci_PickupBehavior;
        $jci_PickupBehavior = True;
        $jsf_PickupBehavior__NULL_PICKUP_BEHAVIOR = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_NULL_PICKUP_BEHAVIOR() is rw { $jci_PickupBehavior or org::allbinary::game::layer::pickup::PickupBehavior.jclinit; $jsf_PickupBehavior__NULL_PICKUP_BEHAVIOR }

    method initFields_PickupBehavior() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getNullInstance_0() {
        $jci_PickupBehavior or org::allbinary::game::layer::pickup::PickupBehavior.jclinit;
        if ((JR.same($jsf_PickupBehavior__NULL_PICKUP_BEHAVIOR, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_PickupBehavior__NULL_PICKUP_BEHAVIOR = JR.c('org::allbinary::game::layer::pickup::PickupBehavior').new.jinit_PickupBehavior_2(JR.c('org::allbinary::game::layer::CollidableCompositeLayer').getNullInstance_0(), 0);
        }
        return $jsf_PickupBehavior__NULL_PICKUP_BEHAVIOR;
    }
    method jinit_PickupBehavior_2($ownerLayerInterface is copy, $countedIndex is copy) {
        self.jinit_Object_0();
        self.initFields_PickupBehavior();
        $!jf_ownerLayerInterface = $ownerLayerInterface;
        $!jf_countedIndex = $countedIndex;
        self;
    }
    method doPickup_1($pickupProcessorInterface is copy) {
        {
            my $healthInterfaceCompositeInterface = $!jf_ownerLayerInterface;
            if ($healthInterfaceCompositeInterface.getHealthInterface_0().isAlive_0()) {
                $pickupProcessorInterface.process_1($!jf_ownerLayerInterface);
            }
            CATCH { default {
                my $jcaughtN72892 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72892, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72892;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'doPickup', $e);
                } else {
                    JR.throw($jcaughtN72892);
                }
            } }
        }
    }
    method doPickupLayer_1($pickupLayerInterface is copy) {
        {
            my $pickedUpLayerInterfaceFactoryInterface = $pickupLayerInterface.getPickedUpLayerInterfaceFactoryInterface_0();
            my $pickedUpLayerType = $pickedUpLayerInterfaceFactoryInterface.getPickedUpLayerType_0();
            my $pickedUpLayerTypeFactory = JR.c('org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory').getInstance_0();
            if (((((JR.same($pickedUpLayerType, $pickedUpLayerTypeFactory.jf_BEAM)) || (JR.same($pickedUpLayerType, $pickedUpLayerTypeFactory.jf_MINE))) || (JR.same($pickedUpLayerType, $pickedUpLayerTypeFactory.jf_PROJECTILE))) || (JR.same($pickedUpLayerType, $pickedUpLayerTypeFactory.jf_ENHANCEMENT)))) {
                self.add_1($pickedUpLayerInterfaceFactoryInterface);
            } elsif ((JR.same($pickedUpLayerInterfaceFactoryInterface.getPickedUpLayerType_0(), $pickedUpLayerTypeFactory.jf_PART))) {
                my $collidableDestroyableDamageableLayer = $!jf_ownerLayerInterface;
                $collidableDestroyableDamageableLayer.addPart_1($pickedUpLayerInterfaceFactoryInterface);
            } elsif ((JR.same($pickedUpLayerType, $pickedUpLayerTypeFactory.jf_NONE))) {
            } else {
                my $pickupProcessorInterface = $pickedUpLayerInterfaceFactoryInterface;
                self.doPickup_1($pickupProcessorInterface);
            }
            $pickupLayerInterface.setPickedUp_0();
            CATCH { default {
                my $jcaughtN73242 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73242, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73242;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4($commonStrings.jf_EXCEPTION, self, 'doPickup', $e);
                } else {
                    JR.throw($jcaughtN73242);
                }
            } }
        }
    }
    method add_1($countedPickedUpLayerInterfaceFactoryInterface is copy) {
        my $partIndex = JR.i32($countedPickedUpLayerInterfaceFactoryInterface.getId_0() + $!jf_countedIndex);
        self.addAt_2($countedPickedUpLayerInterfaceFactoryInterface, $partIndex);
    }
    method addAt_2($countedPickedUpLayerInterfaceFactoryInterface is copy, $partIndex is copy) {
        my $collidableDestroyableDamageableLayer = $!jf_ownerLayerInterface;
        my $countedLayerInterfaceFactory = $collidableDestroyableDamageableLayer.getPartInterfaceArray_0()[$partIndex];
        $countedLayerInterfaceFactory.setTotal_1(JR.i32($countedLayerInterfaceFactory.getTotal_0() + $countedPickedUpLayerInterfaceFactoryInterface.getTotal_0()));
    }
    method getFirstAvailableCountedLayerInterfaceFactory_1($pickedUpLayerTypeArray is copy) {
        my $collidableDestroyableDamageableLayer = $!jf_ownerLayerInterface;
        my $partInterfaceArray = $collidableDestroyableDamageableLayer.getPartInterfaceArray_0();
        my $size = $partInterfaceArray.elems;
        my $nextCountedLayerInterfaceFactory = Any;
        my $countedPickedUpLayerInterfaceFactory = Any;
        {
            my $index = $!jf_countedIndex;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $nextCountedLayerInterfaceFactory = $collidableDestroyableDamageableLayer.getPartInterfaceArray_0()[$index];
            $countedPickedUpLayerInterfaceFactory = $nextCountedLayerInterfaceFactory.getCountedPickedUpLayerInterfaceFactory_0();
            {
                my $index2 = $pickedUpLayerTypeArray.elems;
                loop (; (JR.inc('INT', $index2, -1) >= 0); ) {
                if ((JR.same($countedPickedUpLayerInterfaceFactory.getPickedUpLayerType_0(), $pickedUpLayerTypeArray[$index2]))) {
                    if (($nextCountedLayerInterfaceFactory.getTotal_0() > 0)) {
                        return $nextCountedLayerInterfaceFactory;
                    }
                }
            }
            }
        }
        }
        return JR.c('org::allbinary::game::part::CountedLayerInterfaceFactoryPart').jsget_NULL_COUNTED_LAYER_INTERFACE_FACTORY;
    }
    method getCountedLayerInterfaceFactoryForSlot_1($slotIndex is copy) {
        my $currentSlot = 0;
        my $collidableDestroyableDamageableLayer = $!jf_ownerLayerInterface;
        my $partInterfaceArray = $collidableDestroyableDamageableLayer.getPartInterfaceArray_0();
        my $size = $partInterfaceArray.elems;
        my $nextCountedLayerInterfaceFactory = Any;
        {
            my $index = $!jf_countedIndex;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $nextCountedLayerInterfaceFactory = $collidableDestroyableDamageableLayer.getPartInterfaceArray_0()[$index];
            if (($nextCountedLayerInterfaceFactory.getTotal_0() > 0)) {
                if (($currentSlot == $slotIndex)) {
                    return $nextCountedLayerInterfaceFactory;
                } else {
                    JR.inc('INT', $currentSlot, 1);
                }
            }
        }
        }
        return JR.c('org::allbinary::game::part::CountedLayerInterfaceFactoryPart').jsget_NULL_COUNTED_LAYER_INTERFACE_FACTORY;
    }
    method getCountedIndex_0() {
        return $!jf_countedIndex;
    }
}


JR.register('org::allbinary::game::layer::pickup::PickupBehavior', org::allbinary::game::layer::pickup::PickupBehavior);

