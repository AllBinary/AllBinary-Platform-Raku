# Generated Code Do Not Modify
# package org.allbinary.game.collision
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::collision::CollisionProcessor;
my $jci_CollisionThreedProcessor;

class org::allbinary::game::collision::CollisionThreedProcessor is org::allbinary::game::collision::CollisionProcessor {

    submethod TWEAK() { $jci_CollisionThreedProcessor or org::allbinary::game::collision::CollisionThreedProcessor.jclinit; }

    method jclinit() {
        return if $jci_CollisionThreedProcessor;
        $jci_CollisionThreedProcessor = True;
        org::allbinary::game::collision::CollisionProcessor.jclinit;
    }

    method initFields_CollisionThreedProcessor() {
        self;
    }

    method jinit_CollisionThreedProcessor_0() {
        self.jinit_CollisionProcessor_0();
        self.initFields_CollisionThreedProcessor();
        self;
    }
    method isCollision_2($myLayer is copy, $myLayer2 is copy) {
        if ((((((($myLayer2.getXP_0() >= $myLayer.getX2_0()) || ($myLayer2.getYP_0() >= $myLayer.getY2_0())) || ($myLayer2.getX2_0() <= $myLayer.getXP_0())) || ($myLayer2.getY2_0() <= $myLayer.getYP_0())) || ($myLayer2.getZP_0() < $myLayer.getZ2_0())) || ($myLayer2.getZ2_0() > $myLayer.getZP_0()))) {
            return False;
        } else {
            return True;
        }
    }
}


JR.register('org::allbinary::game::collision::CollisionThreedProcessor', org::allbinary::game::collision::CollisionThreedProcessor);

