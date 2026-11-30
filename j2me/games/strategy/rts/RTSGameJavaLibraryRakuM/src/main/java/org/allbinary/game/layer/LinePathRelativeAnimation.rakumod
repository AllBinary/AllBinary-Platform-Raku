# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::LinePathAnimation;
my $jci_LinePathRelativeAnimation;
my $jsf_LinePathRelativeAnimation__instanceC = Any;

class org::allbinary::game::layer::LinePathRelativeAnimation is org::allbinary::game::layer::LinePathAnimation {

    submethod TWEAK() { $jci_LinePathRelativeAnimation or org::allbinary::game::layer::LinePathRelativeAnimation.jclinit; }

    method jclinit() {
        return if $jci_LinePathRelativeAnimation;
        $jci_LinePathRelativeAnimation = True;
        org::allbinary::game::layer::LinePathAnimation.jclinit;
        $jsf_LinePathRelativeAnimation__instanceC = JR.c('org::allbinary::game::layer::LinePathRelativeAnimation').new.jinit_LinePathRelativeAnimation_0();
    }
    method jsget_instanceC() is rw { $jci_LinePathRelativeAnimation or org::allbinary::game::layer::LinePathRelativeAnimation.jclinit; $jsf_LinePathRelativeAnimation__instanceC }

    method initFields_LinePathRelativeAnimation() {
        self;
    }

    method jinit_LinePathRelativeAnimation_0() {
        self.jinit_LinePathAnimation_0();
        self.initFields_LinePathRelativeAnimation();
        self;
    }
    method getInstance_0() {
        $jci_LinePathRelativeAnimation or org::allbinary::game::layer::LinePathRelativeAnimation.jclinit;
        return $jsf_LinePathRelativeAnimation__instanceC;
    }
    method paint_4($graphics is copy, $point is copy, $nextPoint is copy, $tiledLayer is copy) {
        $graphics.drawLine_4(JR.i32($nextPoint.getX_0() - $tiledLayer.getXP_0()), JR.i32($nextPoint.getY_0() - $tiledLayer.getYP_0()), JR.i32($point.getX_0() - $tiledLayer.getXP_0()), JR.i32($point.getY_0() - $tiledLayer.getYP_0()));
    }
}


JR.register('org::allbinary::game::layer::LinePathRelativeAnimation', org::allbinary::game::layer::LinePathRelativeAnimation);

