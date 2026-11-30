# Generated Code Do Not Modify
# package org.allbinary.game.collision
use v6.d;
need JR;
need java::lang::Object;
my $jci_CollisionProcessor;

class org::allbinary::game::collision::CollisionProcessor is java::lang::Object {

    submethod TWEAK() { $jci_CollisionProcessor or org::allbinary::game::collision::CollisionProcessor.jclinit; }

    method jclinit() {
        return if $jci_CollisionProcessor;
        $jci_CollisionProcessor = True;
    }

    method initFields_CollisionProcessor() {
        self;
    }

    method jinit_CollisionProcessor_0() {
        self.jinit_Object_0();
        self.initFields_CollisionProcessor();
        self;
    }
    method isCollision_2($myLayer is copy, $myLayer2 is copy) {
        return False;
    }
}


JR.register('org::allbinary::game::collision::CollisionProcessor', org::allbinary::game::collision::CollisionProcessor);

