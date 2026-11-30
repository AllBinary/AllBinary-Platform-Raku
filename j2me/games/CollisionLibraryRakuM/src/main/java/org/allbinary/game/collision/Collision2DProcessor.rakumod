# Generated Code Do Not Modify
# package org.allbinary.game.collision
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::collision::CollisionProcessor;
my $jci_Collision2DProcessor;

class org::allbinary::game::collision::Collision2DProcessor is org::allbinary::game::collision::CollisionProcessor {

    submethod TWEAK() { $jci_Collision2DProcessor or org::allbinary::game::collision::Collision2DProcessor.jclinit; }

    method jclinit() {
        return if $jci_Collision2DProcessor;
        $jci_Collision2DProcessor = True;
        org::allbinary::game::collision::CollisionProcessor.jclinit;
    }

    method initFields_Collision2DProcessor() {
        self;
    }

    method jinit_Collision2DProcessor_0() {
        self.jinit_CollisionProcessor_0();
        self.initFields_Collision2DProcessor();
        self;
    }
    method isCollision_2($myLayer is copy, $myLayer2 is copy) {
        if ((((($myLayer2.getXP_0() >= $myLayer.getX2_0()) || ($myLayer2.getYP_0() >= $myLayer.getY2_0())) || ($myLayer2.getX2_0() <= $myLayer.getXP_0())) || ($myLayer2.getY2_0() <= $myLayer.getYP_0()))) {
            return False;
        } else {
            return True;
        }
    }
}


JR.register('org::allbinary::game::collision::Collision2DProcessor', org::allbinary::game::collision::Collision2DProcessor);

