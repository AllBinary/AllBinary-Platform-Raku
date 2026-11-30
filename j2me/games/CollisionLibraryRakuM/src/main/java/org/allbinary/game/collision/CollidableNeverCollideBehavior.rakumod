# Generated Code Do Not Modify
# package org.allbinary.game.collision
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::collision::CollidableBaseBehavior;
my $jci_CollidableNeverCollideBehavior;

class org::allbinary::game::collision::CollidableNeverCollideBehavior is org::allbinary::game::collision::CollidableBaseBehavior {

    submethod TWEAK() { $jci_CollidableNeverCollideBehavior or org::allbinary::game::collision::CollidableNeverCollideBehavior.jclinit; }

    method jclinit() {
        return if $jci_CollidableNeverCollideBehavior;
        $jci_CollidableNeverCollideBehavior = True;
        org::allbinary::game::collision::CollidableBaseBehavior.jclinit;
    }

    method initFields_CollidableNeverCollideBehavior() {
        self;
    }
    method jinit_CollidableNeverCollideBehavior_1($isCollidable is copy) {
        self.jinit_CollidableBaseBehavior_1($isCollidable);
        self.initFields_CollidableNeverCollideBehavior();
        self;
    }
    method isCollision_2($ownerLayer is copy, $allbinaryCollidableLayer is copy) {
        return False;
    }
    method collide_2($ownerLayer is copy, $allbinaryCollidableLayer is copy) {
    }
    method collideInterface_2($ownerLayer is copy, $collidableInterfaceCompositeInterface is copy) {
    }
    method isCollisionInterface_2($ownerLayer is copy, $collidableInterfaceCompositeInterface is copy) {
        return False;
    }
}


JR.register('org::allbinary::game::collision::CollidableNeverCollideBehavior', org::allbinary::game::collision::CollidableNeverCollideBehavior);

