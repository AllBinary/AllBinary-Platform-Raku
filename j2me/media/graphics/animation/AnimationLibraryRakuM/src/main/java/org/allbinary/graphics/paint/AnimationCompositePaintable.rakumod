# Generated Code Do Not Modify
# package org.allbinary.graphics.paint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::InitUpdatePaintable;
my $jci_AnimationCompositePaintable;

class org::allbinary::graphics::paint::AnimationCompositePaintable is org::allbinary::graphics::paint::InitUpdatePaintable {
    has $.jf_animationInterface is rw = Any;

    submethod TWEAK() { $jci_AnimationCompositePaintable or org::allbinary::graphics::paint::AnimationCompositePaintable.jclinit; }

    method jclinit() {
        return if $jci_AnimationCompositePaintable;
        $jci_AnimationCompositePaintable = True;
        org::allbinary::graphics::paint::InitUpdatePaintable.jclinit;
    }

    method initFields_AnimationCompositePaintable() {
        self;
    }
    method jinit_AnimationCompositePaintable_1($animationInterface is copy) {
        self.jinit_InitUpdatePaintable_0();
        self.initFields_AnimationCompositePaintable();
        $!jf_animationInterface = $animationInterface;
        self;
    }
    method paint_1($graphics is copy) {
        $!jf_animationInterface.paintXY_3($graphics, 0, 0);
    }
    method paintThreed_1($graphics is copy) {
        $!jf_animationInterface.paintThreedXYZ_4($graphics, 0, 0, 0);
    }
}


JR.register('org::allbinary::graphics::paint::AnimationCompositePaintable', org::allbinary::graphics::paint::AnimationCompositePaintable);

