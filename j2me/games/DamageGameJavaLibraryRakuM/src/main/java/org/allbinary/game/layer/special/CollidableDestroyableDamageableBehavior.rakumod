# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::collision::CollidableBaseBehavior;
my $jci_CollidableDestroyableDamageableBehavior;

class org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior is org::allbinary::game::collision::CollidableBaseBehavior {
    has $.jf_damageUtil is rw = Any;

    submethod TWEAK() { $jci_CollidableDestroyableDamageableBehavior or org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior.jclinit; }

    method jclinit() {
        return if $jci_CollidableDestroyableDamageableBehavior;
        $jci_CollidableDestroyableDamageableBehavior = True;
        org::allbinary::game::collision::CollidableBaseBehavior.jclinit;
    }

    method initFields_CollidableDestroyableDamageableBehavior() {
        $!jf_damageUtil = JR.c('org::allbinary::game::combat::damage::DamageUtil').getInstance_0();
        self;
    }
    method jinit_CollidableDestroyableDamageableBehavior_1($collidable is copy) {
        self.jinit_CollidableBaseBehavior_1($collidable);
        self.initFields_CollidableDestroyableDamageableBehavior();
        self;
    }
    method isCollision_2($ownerLayer is copy, $collisionLayer is copy) {
        if ((!JR.same($ownerLayer.getGroupInterface_0()[0], $collisionLayer.getGroupInterface_0()[0]))) {
            return self.org::allbinary::game::collision::CollidableBaseBehavior::isCollision_2($ownerLayer, $collisionLayer);
        }
        return False;
    }
    method collide_2($ownerLayer is copy, $collidableInterfaceCompositeInterface is copy) {
        my $ownerCollidableDestroyableDamageableLayer = $ownerLayer;
        my $collidableDestroyableDamageableLayer = $collidableInterfaceCompositeInterface;
        $ownerCollidableDestroyableDamageableLayer.damage_2($collidableDestroyableDamageableLayer.getDamage_1(0), 0);
    }
    method isCollisionInterface_2($ownerLayer is copy, $collidableInterfaceCompositeInterface is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2('No Longer Used', self);
        return False;
    }
    method collideInterface_2($ownerLayer is copy, $collidableInterfaceCompositeInterface is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2('No Longer Used', self);
    }
}


JR.register('org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior', org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior);

