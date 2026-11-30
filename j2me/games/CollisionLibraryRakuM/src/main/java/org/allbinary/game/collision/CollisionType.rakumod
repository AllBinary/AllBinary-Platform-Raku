# Generated Code Do Not Modify
# package org.allbinary.game.collision
use v6.d;
need JR;
need java::lang::Object;
my $jci_CollisionType;

class org::allbinary::game::collision::CollisionType is java::lang::Object {
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_CollisionType or org::allbinary::game::collision::CollisionType.jclinit; }

    method jclinit() {
        return if $jci_CollisionType;
        $jci_CollisionType = True;
    }

    method initFields_CollisionType() {
        self;
    }
    method jinit_CollisionType_1($name is copy) {
        self.jinit_Object_0();
        self.initFields_CollisionType();
        $!jf_name = $name;
        self;
    }
    method toString_0() {
        return $!jf_name;
    }
}


JR.register('org::allbinary::game::collision::CollisionType', org::allbinary::game::collision::CollisionType);

