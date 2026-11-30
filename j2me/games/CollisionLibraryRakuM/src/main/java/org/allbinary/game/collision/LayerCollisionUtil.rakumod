# Generated Code Do Not Modify
# package org.allbinary.game.collision
use v6.d;
need JR;
need java::lang::Object;
my $jci_LayerCollisionUtil;
my $jsf_LayerCollisionUtil__instance = Any;

class org::allbinary::game::collision::LayerCollisionUtil is java::lang::Object {
    has $.jf_collisionProcessor is rw = Any;

    submethod TWEAK() { $jci_LayerCollisionUtil or org::allbinary::game::collision::LayerCollisionUtil.jclinit; }

    method jclinit() {
        return if $jci_LayerCollisionUtil;
        $jci_LayerCollisionUtil = True;
        $jsf_LayerCollisionUtil__instance = JR.c('org::allbinary::game::collision::LayerCollisionUtil').new.jinit_LayerCollisionUtil_0();
    }
    method jsget_instance() is rw { $jci_LayerCollisionUtil or org::allbinary::game::collision::LayerCollisionUtil.jclinit; $jsf_LayerCollisionUtil__instance }

    method initFields_LayerCollisionUtil() {
        self;
    }
    method getInstance_0() {
        $jci_LayerCollisionUtil or org::allbinary::game::collision::LayerCollisionUtil.jclinit;
        return $jsf_LayerCollisionUtil__instance;
    }
    method jinit_LayerCollisionUtil_0() {
        self.jinit_Object_0();
        self.initFields_LayerCollisionUtil();
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        my $gameFeatureFactory = JR.c('org::allbinary::game::configuration::feature::GameFeatureFactory').getInstance_0();
        if ((JR.c('org::allbinary::graphics::opengles::OpenGLFeatureUtil').getInstance_0().isAnyThreed_0() && (!$features.isFeature_1($gameFeatureFactory.jf_COLLISIONS_FORCED_TWO_DIMENSIONAL)))) {
            $!jf_collisionProcessor = JR.c('org::allbinary::game::collision::CollisionThreedProcessor').new.jinit_CollisionThreedProcessor_0();
        } else {
            $!jf_collisionProcessor = JR.c('org::allbinary::game::collision::Collision2DProcessor').new.jinit_Collision2DProcessor_0();
        }
        self;
    }
    method isCollision_2($myLayer is copy, $myLayer2 is copy) {
        return $!jf_collisionProcessor.isCollision_2($myLayer, $myLayer2);
    }
}


JR.register('org::allbinary::game::collision::LayerCollisionUtil', org::allbinary::game::collision::LayerCollisionUtil);

