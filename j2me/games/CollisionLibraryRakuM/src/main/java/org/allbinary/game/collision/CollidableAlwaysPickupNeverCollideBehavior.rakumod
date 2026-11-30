# Generated Code Do Not Modify
# package org.allbinary.game.collision
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::collision::CollidableNeverCollideBehavior;
my $jci_CollidableAlwaysPickupNeverCollideBehavior;

class org::allbinary::game::collision::CollidableAlwaysPickupNeverCollideBehavior is org::allbinary::game::collision::CollidableNeverCollideBehavior {

    submethod TWEAK() { $jci_CollidableAlwaysPickupNeverCollideBehavior or org::allbinary::game::collision::CollidableAlwaysPickupNeverCollideBehavior.jclinit; }

    method jclinit() {
        return if $jci_CollidableAlwaysPickupNeverCollideBehavior;
        $jci_CollidableAlwaysPickupNeverCollideBehavior = True;
        org::allbinary::game::collision::CollidableNeverCollideBehavior.jclinit;
    }

    method initFields_CollidableAlwaysPickupNeverCollideBehavior() {
        self;
    }
    method jinit_CollidableAlwaysPickupNeverCollideBehavior_0() {
        self.jinit_CollidableNeverCollideBehavior_1(True);
        self.initFields_CollidableAlwaysPickupNeverCollideBehavior();
        self;
    }
    method getCollisionTypeWith_1($layerInterface is copy) {
        return JR.c('org::allbinary::game::collision::CollisionTypeFactory').getInstance_0().jf_PICKUP;
    }
}


JR.register('org::allbinary::game::collision::CollidableAlwaysPickupNeverCollideBehavior', org::allbinary::game::collision::CollidableAlwaysPickupNeverCollideBehavior);

