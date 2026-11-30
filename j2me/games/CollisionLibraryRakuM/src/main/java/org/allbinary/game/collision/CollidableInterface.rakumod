# Generated Code Do Not Modify
# package org.allbinary.game.collision
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::NamedInterface;
my $jci_CollidableInterface;

role org::allbinary::game::collision::CollidableInterface does org::allbinary::layer::NamedInterface {
}

class org::allbinary::game::collision::CollidableInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_CollidableInterface;
        $jci_CollidableInterface = True;
    }
    
    
    
    
}


JR.register('org::allbinary::game::collision::CollidableInterface', org::allbinary::game::collision::CollidableInterface);
JR.register('org::allbinary::game::collision::CollidableInterface_jstatics', org::allbinary::game::collision::CollidableInterface_jstatics);
#jdeclare: isCollidable_1 isCollision_2 collide_2 getCollisionTypeWith_1

