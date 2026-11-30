# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior;
my $jci_CollidableRTSBehavior;

class org::allbinary::game::layer::CollidableRTSBehavior is org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior {

    submethod TWEAK() { $jci_CollidableRTSBehavior or org::allbinary::game::layer::CollidableRTSBehavior.jclinit; }

    method jclinit() {
        return if $jci_CollidableRTSBehavior;
        $jci_CollidableRTSBehavior = True;
        org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior.jclinit;
    }

    method initFields_CollidableRTSBehavior() {
        self;
    }
    method jinit_CollidableRTSBehavior_1($collidable is copy) {
        self.jinit_CollidableDestroyableDamageableBehavior_1($collidable);
        self.initFields_CollidableRTSBehavior();
        self;
    }
    method isCollision_2($ownerLayer is copy, $collidableInterfaceCompositeInterface is copy) {
        my $collisionTypeFactory = JR.c('org::allbinary::game::collision::CollisionTypeFactory').getInstance_0();
        my $collisionType = $collidableInterfaceCompositeInterface.getCollidableInferface_0().getCollisionTypeWith_1($ownerLayer);
        if ((JR.same($collisionType, $collisionTypeFactory.jf_PICKUP))) {
        } elsif ((JR.same($collisionType, $collisionTypeFactory.jf_COLLISION))) {
            return self.org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior::isCollision_2($ownerLayer, $collidableInterfaceCompositeInterface);
        } else {
            if ((((($collidableInterfaceCompositeInterface.getX2_0() <= $ownerLayer.getXP_0()) || ($collidableInterfaceCompositeInterface.getY2_0() <= $ownerLayer.getYP_0())) || ($collidableInterfaceCompositeInterface.getYP_0() >= $ownerLayer.getY2_0())) || ($collidableInterfaceCompositeInterface.getXP_0() >= $ownerLayer.getX2_0()))) {
                return False;
            } else {
                return True;
            }
        }
        return False;
    }
    method collide_2($ownerLayer is copy, $collidableInterfaceCompositeInterface is copy) {
        my $collisionTypeFactory = JR.c('org::allbinary::game::collision::CollisionTypeFactory').getInstance_0();
        my $collisionType = $collidableInterfaceCompositeInterface.getCollidableInferface_0().getCollisionTypeWith_1($ownerLayer);
        if ((JR.same($collisionType, $collisionTypeFactory.jf_PICKUP))) {
        } elsif ((JR.same($collisionType, $collisionTypeFactory.jf_COLLISION))) {
            self.org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior::collide_2($ownerLayer, $collidableInterfaceCompositeInterface);
        } else {
            self.collideNone_2($ownerLayer, $collidableInterfaceCompositeInterface);
        }
    }
    method collideNone_2($ownerLayer is copy, $collidableInterface is copy) {
    }
}


JR.register('org::allbinary::game::layer::CollidableRTSBehavior', org::allbinary::game::layer::CollidableRTSBehavior);

