# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::CollidableRTSBehavior;
my $jci_CollidableWaypointBehavior;

class org::allbinary::game::layer::waypoint::CollidableWaypointBehavior is org::allbinary::game::layer::CollidableRTSBehavior {

    submethod TWEAK() { $jci_CollidableWaypointBehavior or org::allbinary::game::layer::waypoint::CollidableWaypointBehavior.jclinit; }

    method jclinit() {
        return if $jci_CollidableWaypointBehavior;
        $jci_CollidableWaypointBehavior = True;
        org::allbinary::game::layer::CollidableRTSBehavior.jclinit;
    }

    method initFields_CollidableWaypointBehavior() {
        self;
    }
    method jinit_CollidableWaypointBehavior_1($collidable is copy) {
        self.jinit_CollidableRTSBehavior_1($collidable);
        self.initFields_CollidableWaypointBehavior();
        self;
    }
    method isCollision_2($ownerLayer is copy, $collisionLayer is copy) {
        return False;
    }
    method collide_2($ownerLayer is copy, $collisionLayer is copy) {
    }
    method isCollisionInterface_2($ownerLayer is copy, $collidableInterface is copy) {
        return False;
    }
    method collideInterface_2($ownerLayer is copy, $collidableInterface is copy) {
    }
}


JR.register('org::allbinary::game::layer::waypoint::CollidableWaypointBehavior', org::allbinary::game::layer::waypoint::CollidableWaypointBehavior);

