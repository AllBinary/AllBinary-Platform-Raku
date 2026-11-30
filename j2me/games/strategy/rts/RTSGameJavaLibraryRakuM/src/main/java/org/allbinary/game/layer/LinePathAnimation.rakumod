# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_LinePathAnimation;
my $jsf_LinePathAnimation__instance = Any;

class org::allbinary::game::layer::LinePathAnimation is java::lang::Object {

    submethod TWEAK() { $jci_LinePathAnimation or org::allbinary::game::layer::LinePathAnimation.jclinit; }

    method jclinit() {
        return if $jci_LinePathAnimation;
        $jci_LinePathAnimation = True;
        $jsf_LinePathAnimation__instance = JR.c('org::allbinary::game::layer::LinePathAnimation').new.jinit_LinePathAnimation_0();
    }
    method jsget_instance() is rw { $jci_LinePathAnimation or org::allbinary::game::layer::LinePathAnimation.jclinit; $jsf_LinePathAnimation__instance }

    method initFields_LinePathAnimation() {
        self;
    }

    method jinit_LinePathAnimation_0() {
        self.jinit_Object_0();
        self.initFields_LinePathAnimation();
        self;
    }
    method getInstance_0() {
        $jci_LinePathAnimation or org::allbinary::game::layer::LinePathAnimation.jclinit;
        return $jsf_LinePathAnimation__instance;
    }
    method paint_4($graphics is copy, $point is copy, $nextPoint is copy, $tiledLayer is copy) {
        $graphics.drawLine_4($nextPoint.getX_0(), $nextPoint.getY_0(), $point.getX_0(), $point.getY_0());
    }
}


JR.register('org::allbinary::game::layer::LinePathAnimation', org::allbinary::game::layer::LinePathAnimation);

