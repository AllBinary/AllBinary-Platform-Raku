# Generated Code Do Not Modify
# package org.allbinary.game.collision
use v6.d;
need JR;
need java::lang::Object;
my $jci_CollisionTypeFactory;
my $jsf_CollisionTypeFactory__SINGLETON = Any;

class org::allbinary::game::collision::CollisionTypeFactory is java::lang::Object {
    has $.jf_NONE is rw = Any;
    has $.jf_DAMAGE is rw = Any;
    has $.jf_PICKUP is rw = Any;
    has $.jf_COLLISION is rw = Any;

    submethod TWEAK() { $jci_CollisionTypeFactory or org::allbinary::game::collision::CollisionTypeFactory.jclinit; }

    method jclinit() {
        return if $jci_CollisionTypeFactory;
        $jci_CollisionTypeFactory = True;
        $jsf_CollisionTypeFactory__SINGLETON = JR.c('org::allbinary::game::collision::CollisionTypeFactory').new.jinit_CollisionTypeFactory_0();
    }
    method jsget_SINGLETON() is rw { $jci_CollisionTypeFactory or org::allbinary::game::collision::CollisionTypeFactory.jclinit; $jsf_CollisionTypeFactory__SINGLETON }

    method initFields_CollisionTypeFactory() {
        $!jf_NONE = JR.c('org::allbinary::game::collision::CollisionType').new.jinit_CollisionType_1('None');
        $!jf_DAMAGE = JR.c('org::allbinary::game::collision::CollisionType').new.jinit_CollisionType_1('Damage');
        $!jf_PICKUP = JR.c('org::allbinary::game::collision::CollisionType').new.jinit_CollisionType_1('Pickup');
        $!jf_COLLISION = JR.c('org::allbinary::game::collision::CollisionType').new.jinit_CollisionType_1('Collision');
        self;
    }

    method jinit_CollisionTypeFactory_0() {
        self.jinit_Object_0();
        self.initFields_CollisionTypeFactory();
        self;
    }
    method getInstance_0() {
        $jci_CollisionTypeFactory or org::allbinary::game::collision::CollisionTypeFactory.jclinit;
        return $jsf_CollisionTypeFactory__SINGLETON;
    }
}


JR.register('org::allbinary::game::collision::CollisionTypeFactory', org::allbinary::game::collision::CollisionTypeFactory);

