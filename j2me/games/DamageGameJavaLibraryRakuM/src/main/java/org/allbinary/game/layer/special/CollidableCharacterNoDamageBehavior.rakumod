# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior;
my $jci_CollidableCharacterNoDamageBehavior;

class org::allbinary::game::layer::special::CollidableCharacterNoDamageBehavior is org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior {

    submethod TWEAK() { $jci_CollidableCharacterNoDamageBehavior or org::allbinary::game::layer::special::CollidableCharacterNoDamageBehavior.jclinit; }

    method jclinit() {
        return if $jci_CollidableCharacterNoDamageBehavior;
        $jci_CollidableCharacterNoDamageBehavior = True;
        org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior.jclinit;
    }

    method initFields_CollidableCharacterNoDamageBehavior() {
        self;
    }
    method jinit_CollidableCharacterNoDamageBehavior_1($collidable is copy) {
        self.jinit_CollidableDestroyableDamageableBehavior_1($collidable);
        self.initFields_CollidableCharacterNoDamageBehavior();
        self;
    }
    method collide_2($ownerLayer is copy, $collidableInterfaceCompositeInterface is copy) {
        my $collisionTypeFactory = JR.c('org::allbinary::game::collision::CollisionTypeFactory').getInstance_0();
        my $collisionType = $collidableInterfaceCompositeInterface.getCollidableInferface_0().getCollisionTypeWith_1($ownerLayer);
        if ((JR.same($collisionType, $collisionTypeFactory.jf_PICKUP))) {
            my $collidableDestroyableDamageableLayer = $ownerLayer;
            $collidableDestroyableDamageableLayer.getPickupBehavior_0().doPickupLayer_1($collidableInterfaceCompositeInterface);
        } else {
        }
    }
    method collideInterface_2($ownerLayer is copy, $collidableInterfaceCompositeInterface is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(self.jf_commonStrings.jf_NOT_IMPLEMENTED, self);
    }
}


JR.register('org::allbinary::game::layer::special::CollidableCharacterNoDamageBehavior', org::allbinary::game::layer::special::CollidableCharacterNoDamageBehavior);

