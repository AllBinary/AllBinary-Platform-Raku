# Generated Code Do Not Modify
# package org.allbinary.game.layer.weapon
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior;
my $jci_CollidableWeaponBehavior;
my $jsf_CollidableWeaponBehavior__NULL_COLLIDABLE_WEAPON_BEHAVIOR = Any;

class org::allbinary::game::layer::weapon::CollidableWeaponBehavior is org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior {
    has $.jf_collided is rw = False;
    has $.jf_collisionHelper is rw = Any;

    submethod TWEAK() { $jci_CollidableWeaponBehavior or org::allbinary::game::layer::weapon::CollidableWeaponBehavior.jclinit; }

    method jclinit() {
        return if $jci_CollidableWeaponBehavior;
        $jci_CollidableWeaponBehavior = True;
        org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior.jclinit;
        $jsf_CollidableWeaponBehavior__NULL_COLLIDABLE_WEAPON_BEHAVIOR = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_NULL_COLLIDABLE_WEAPON_BEHAVIOR() is rw { $jci_CollidableWeaponBehavior or org::allbinary::game::layer::weapon::CollidableWeaponBehavior.jclinit; $jsf_CollidableWeaponBehavior__NULL_COLLIDABLE_WEAPON_BEHAVIOR }

    method initFields_CollidableWeaponBehavior() {
        self;
    }
    method getNullInstance_0() {
        $jci_CollidableWeaponBehavior or org::allbinary::game::layer::weapon::CollidableWeaponBehavior.jclinit;
        if ((JR.same($jsf_CollidableWeaponBehavior__NULL_COLLIDABLE_WEAPON_BEHAVIOR, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_CollidableWeaponBehavior__NULL_COLLIDABLE_WEAPON_BEHAVIOR = JR.c('org::allbinary::game::layer::weapon::CollidableWeaponBehavior').new.jinit_CollidableWeaponBehavior_1(False);
        }
        return $jsf_CollidableWeaponBehavior__NULL_COLLIDABLE_WEAPON_BEHAVIOR;
    }
    method jinit_CollidableWeaponBehavior_1($collidable is copy) {
        self.jinit_CollidableDestroyableDamageableBehavior_1($collidable);
        self.initFields_CollidableWeaponBehavior();
        self.setCollided_1(False);
        self.setCollidable_1(True);
        $!jf_collisionHelper = JR.c('org::allbinary::game::collision::CollidableHelperFactory').getInstance_0();
        self;
    }
    method init_1($sourceLayerInterface is copy) {
        self.setCollided_1(False);
        $!jf_collisionHelper.setOwnerLayerInterface_1($sourceLayerInterface);
    }
    method isCollision_2($ownerLayer is copy, $collisionLayer is copy) {
        if ($!jf_collisionHelper.isCollidable_1($collisionLayer)) {
            if ((!JR.same($ownerLayer.getGroupInterface_0()[0], $collisionLayer.getGroupInterface_0()[0]))) {
                return self.org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior::isCollision_2($ownerLayer, $collisionLayer);
            }
        }
        return False;
    }
    method collide_2($ownerLayer is copy, $collisionLayer is copy) {
        self.org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior::collide_2($ownerLayer, $collisionLayer);
        $!jf_collided = True;
    }
    method isCollisionInterface_2($ownerLayer is copy, $collidableInterfaceCompositeInterface is copy) {
        if ($!jf_collisionHelper.isCollidable_1($collidableInterfaceCompositeInterface)) {
            my $layerInterface = $collidableInterfaceCompositeInterface;
            if ((!JR.same($ownerLayer.getGroupInterface_0()[0], $layerInterface.getGroupInterface_0()[0]))) {
                if (self.jf_layerCollisionUtil.isCollision_2($ownerLayer, $layerInterface)) {
                    return True;
                }
            }
        }
        return False;
    }
    method collideInterface_2($ownerLayer is copy, $collidableInterfaceCompositeInterface is copy) {
        my $ownerDamageableInterface = $ownerLayer;
        my $damageableInterface = $collidableInterfaceCompositeInterface;
        self.jf_damageUtil.process_2($ownerDamageableInterface, $damageableInterface);
        $!jf_collided = True;
    }
    method getCollisionTypeWith_1($layerInterface is copy) {
        return JR.c('org::allbinary::game::collision::CollisionTypeFactory').getInstance_0().jf_COLLISION;
    }
    method isCollided_0() {
        return $!jf_collided;
    }
    method setCollided_1($collided is copy) {
        $!jf_collided = $collided;
    }
}


JR.register('org::allbinary::game::layer::weapon::CollidableWeaponBehavior', org::allbinary::game::layer::weapon::CollidableWeaponBehavior);

