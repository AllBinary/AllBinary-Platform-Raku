# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior;
my $jci_CollidableVehicleBehavior;

class org::allbinary::game::layer::CollidableVehicleBehavior is org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior {
    has $.jf_totalImpactVelocity is rw = 0;
    has $.jf_halfImpactVelocityX is rw = 0;
    has $.jf_halfImpactVelocityY is rw = 0;

    submethod TWEAK() { $jci_CollidableVehicleBehavior or org::allbinary::game::layer::CollidableVehicleBehavior.jclinit; }

    method jclinit() {
        return if $jci_CollidableVehicleBehavior;
        $jci_CollidableVehicleBehavior = True;
        org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior.jclinit;
    }

    method initFields_CollidableVehicleBehavior() {
        $!jf_totalImpactVelocity = 0;
        self;
    }
    method jinit_CollidableVehicleBehavior_1($collidable is copy) {
        self.jinit_CollidableDestroyableDamageableBehavior_1($collidable);
        self.initFields_CollidableVehicleBehavior();
        self;
    }
    method collide_2($ownerLayer is copy, $collidableInterfaceCompositeInterface is copy) {
        my $collisionTypeFactory = JR.c('org::allbinary::game::collision::CollisionTypeFactory').getInstance_0();
        my $collisionType = $collidableInterfaceCompositeInterface.getCollidableInferface_0().getCollisionTypeWith_1($ownerLayer);
        if ((JR.same($collisionType, $collisionTypeFactory.jf_PICKUP))) {
            my $collidableDestroyableDamageableLayer = ($ownerLayer);
            $collidableDestroyableDamageableLayer.getPickupBehavior_0().doPickupLayer_1($collidableInterfaceCompositeInterface);
        } elsif ((JR.same($collisionType, $collisionTypeFactory.jf_COLLISION))) {
            self.org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior::collide_2($ownerLayer, $collidableInterfaceCompositeInterface);
        } else {
            self.collideVehicle_2($ownerLayer, $collidableInterfaceCompositeInterface);
        }
    }
    method collideInterface_2($ownerLayer is copy, $collidableInterfaceCompositeInterface is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2('Don\'t Use Interface Version It Is Slower', self);
    }
    method collideVehicle_2($ownerLayer is copy, $vehiclePropertiesCompositeInterface is copy) {
        my $ownerVehicleLayerInterface = ($ownerLayer);
        my $ownerVehicleProperties = $ownerVehicleLayerInterface.getVehicleProperties_0();
        my $vehicleProperties = $vehiclePropertiesCompositeInterface.getVehicleProperties_0();
        my $impactVelocityX = JR.arith('MINUS', $ownerVehicleProperties.getVelocityProperties_0().getVelocityXBasicDecimalP_0().getUnscaled_0(), $vehicleProperties.getVelocityProperties_0().getVelocityXBasicDecimalP_0().getUnscaled_0());
        my $impactVelocityY = JR.arith('MINUS', $ownerVehicleProperties.getVelocityProperties_0().getVelocityYBasicDecimalP_0().getUnscaled_0(), $vehicleProperties.getVelocityProperties_0().getVelocityYBasicDecimalP_0().getUnscaled_0());
        if (($impactVelocityX != 0)) {
            $!jf_halfImpactVelocityX = (JR.lshr($impactVelocityX, 1));
            $ownerVehicleProperties.getVelocityProperties_0().getVelocityXBasicDecimalP_0().addlong_1($!jf_halfImpactVelocityX);
            $vehicleProperties.getVelocityProperties_0().getVelocityXBasicDecimalP_0().addlong_1($!jf_halfImpactVelocityX);
        } else {
        }
        if (($impactVelocityY != 0)) {
            $!jf_halfImpactVelocityY = (JR.lshr($impactVelocityY, 1));
            $ownerVehicleProperties.getVelocityProperties_0().getVelocityYBasicDecimalP_0().addlong_1($!jf_halfImpactVelocityY);
            $vehicleProperties.getVelocityProperties_0().getVelocityXBasicDecimalP_0().addlong_1($!jf_halfImpactVelocityY);
        } else {
        }
        self.collideFriction_1($ownerVehicleLayerInterface);
        self.collideFriction_1($vehiclePropertiesCompositeInterface);
        $!jf_totalImpactVelocity = JR.i64($impactVelocityX + $impactVelocityY);
    }
    method collideFriction_1($vehiclePropertiesCompositeInterface is copy) {
        my $vehicleFrictionProperties = $vehiclePropertiesCompositeInterface.getVehicleProperties_0().getVehicleFrictionProperties_0();
        $vehiclePropertiesCompositeInterface.getVehicleProperties_0().getVehicleFrictionProperties_0().friction_2($vehiclePropertiesCompositeInterface.getVehicleProperties_0().getVelocityProperties_0(), $vehicleFrictionProperties.getCrashFrictionNominator_0());
    }
}


JR.register('org::allbinary::game::layer::CollidableVehicleBehavior', org::allbinary::game::layer::CollidableVehicleBehavior);

