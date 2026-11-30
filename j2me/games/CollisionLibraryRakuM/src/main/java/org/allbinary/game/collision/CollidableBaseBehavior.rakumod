# Generated Code Do Not Modify
# package org.allbinary.game.collision
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::collision::CollidableInterface;
my $jci_CollidableBaseBehavior;

class org::allbinary::game::collision::CollidableBaseBehavior is java::lang::Object does org::allbinary::game::collision::CollidableInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_layerCollisionUtil is rw = Any;
    has $.jf_collidable is rw = False;

    submethod TWEAK() { $jci_CollidableBaseBehavior or org::allbinary::game::collision::CollidableBaseBehavior.jclinit; }

    method jclinit() {
        return if $jci_CollidableBaseBehavior;
        $jci_CollidableBaseBehavior = True;
    }

    method initFields_CollidableBaseBehavior() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_layerCollisionUtil = JR.c('org::allbinary::game::collision::LayerCollisionUtil').getInstance_0();
        $!jf_collidable = True;
        self;
    }
    method jinit_CollidableBaseBehavior_1($collidable is copy) {
        self.jinit_Object_0();
        self.initFields_CollidableBaseBehavior();
        $!jf_collidable = $collidable;
        self;
    }
    method update_0() {
    }
    method getName_0() {
        return JR.getClass(self).getName_0();
    }
    method setCollidable_1($collidable is copy) {
        $!jf_collidable = $collidable;
    }
    method isCollidable_1($ownerLayer is copy) {
        return $!jf_collidable;
    }
    method collide_2($ownerLayer is copy, $allbinaryCollidableLayer is copy) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_commonStrings.jf_NOT_IMPLEMENTED).append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_COLON_SEP).append_1(JR.getClass(self).getName_0()).toString_0()));
    }
    method isCollision_2($ownerLayer is copy, $collisionLayer is copy) {
        return $!jf_layerCollisionUtil.isCollision_2($ownerLayer, $collisionLayer);
    }
    method isCollisionInterface_2($ownerLayer is copy, $collidableInterfaceCompositeInterface is copy) {
        return $!jf_layerCollisionUtil.isCollision_2($ownerLayer, $collidableInterfaceCompositeInterface);
    }
    method collideInterface_2($ownerLayer is copy, $collidableInterfaceCompositeInterface is copy) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($!jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method paint_2($ownerLayer is copy, $graphics is copy) {
    }
    method getCollisionTypeWith_1($layerInterface is copy) {
        return JR.c('org::allbinary::game::collision::CollisionTypeFactory').getInstance_0().jf_NONE;
    }
}


JR.register('org::allbinary::game::collision::CollidableBaseBehavior', org::allbinary::game::collision::CollidableBaseBehavior);

