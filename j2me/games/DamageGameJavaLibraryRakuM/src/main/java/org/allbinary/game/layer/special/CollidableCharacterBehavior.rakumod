# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior;
my $jci_CollidableCharacterBehavior;

class org::allbinary::game::layer::special::CollidableCharacterBehavior is org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior {

    submethod TWEAK() { $jci_CollidableCharacterBehavior or org::allbinary::game::layer::special::CollidableCharacterBehavior.jclinit; }

    method jclinit() {
        return if $jci_CollidableCharacterBehavior;
        $jci_CollidableCharacterBehavior = True;
        org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior.jclinit;
    }

    method initFields_CollidableCharacterBehavior() {
        self;
    }
    method jinit_CollidableCharacterBehavior_1($collidable is copy) {
        self.jinit_CollidableDestroyableDamageableBehavior_1($collidable);
        self.initFields_CollidableCharacterBehavior();
        self;
    }
    method collide_2($ownerLayer is copy, $collidableInterfaceCompositeInterface is copy) {
        my $collisionTypeFactory = JR.c('org::allbinary::game::collision::CollisionTypeFactory').getInstance_0();
        my $collisionType = $collidableInterfaceCompositeInterface.getCollidableInferface_0().getCollisionTypeWith_1($ownerLayer);
        if ((JR.same($collisionType, $collisionTypeFactory.jf_PICKUP))) {
            my $collidableDestroyableDamageableLayer = $ownerLayer;
            $collidableDestroyableDamageableLayer.getPickupBehavior_0().doPickupLayer_1($collidableInterfaceCompositeInterface);
        } else {
            self.org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior::collide_2($ownerLayer, $collidableInterfaceCompositeInterface);
        }
    }
    method collideInterface_2($ownerLayer is copy, $collidableInterfaceCompositeInterface is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(self.jf_commonStrings.jf_NOT_IMPLEMENTED, self);
    }
}


JR.register('org::allbinary::game::layer::special::CollidableCharacterBehavior', org::allbinary::game::layer::special::CollidableCharacterBehavior);

