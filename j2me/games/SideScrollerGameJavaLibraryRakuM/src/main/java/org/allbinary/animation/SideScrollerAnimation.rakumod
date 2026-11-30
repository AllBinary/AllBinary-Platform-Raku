# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
my $jci_SideScrollerAnimation;

class org::allbinary::animation::SideScrollerAnimation is java::lang::Object {

    submethod TWEAK() { $jci_SideScrollerAnimation or org::allbinary::animation::SideScrollerAnimation.jclinit; }

    method jclinit() {
        return if $jci_SideScrollerAnimation;
        $jci_SideScrollerAnimation = True;
    }

    method initFields_SideScrollerAnimation() {
        self;
    }
    method jinit_SideScrollerAnimation_0() {
        self.jinit_Object_0();
        self.initFields_SideScrollerAnimation();
        self;
    }
    method jump_0() {
    }
    method walk_0() {
    }
    method run_0() {
    }
    method crouch_0() {
    }
}


JR.register('org::allbinary::animation::SideScrollerAnimation', org::allbinary::animation::SideScrollerAnimation);

