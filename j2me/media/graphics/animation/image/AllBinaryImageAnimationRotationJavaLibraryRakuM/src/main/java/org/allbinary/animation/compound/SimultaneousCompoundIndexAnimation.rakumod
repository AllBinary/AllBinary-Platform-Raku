# Generated Code Do Not Modify
# package org.allbinary.animation.compound
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::IndexedAnimation;
my $jci_SimultaneousCompoundIndexAnimation;

class org::allbinary::animation::compound::SimultaneousCompoundIndexAnimation is org::allbinary::animation::IndexedAnimation {
    has $.jf_animationInterfaceArray is rw = Any;

    submethod TWEAK() { $jci_SimultaneousCompoundIndexAnimation or org::allbinary::animation::compound::SimultaneousCompoundIndexAnimation.jclinit; }

    method jclinit() {
        return if $jci_SimultaneousCompoundIndexAnimation;
        $jci_SimultaneousCompoundIndexAnimation = True;
        org::allbinary::animation::IndexedAnimation.jclinit;
    }

    method initFields_SimultaneousCompoundIndexAnimation() {
        self;
    }
    method jinit_SimultaneousCompoundIndexAnimation_2($animationInterfaceArray is copy, $animationBehavior is copy) {
        self.jinit_IndexedAnimation_1($animationBehavior);
        self.initFields_SimultaneousCompoundIndexAnimation();
        $!jf_animationInterfaceArray = $animationInterfaceArray;
        self;
    }
    method setFrame_1($frameIndex is copy) {
        {
            my $index = $!jf_animationInterfaceArray.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $!jf_animationInterfaceArray[$index].setFrame_1($frameIndex);
        }
        }
    }
    method getFrame_0() {
        return $!jf_animationInterfaceArray[0].getFrame_0();
    }
    method getAnimationSize_0() {
        return $!jf_animationInterfaceArray[0].getAnimationSize_0();
    }
    method getSize_0() {
        return $!jf_animationInterfaceArray[0].getSize_0();
    }
    method previousFrame_0() {
        {
            my $index = $!jf_animationInterfaceArray.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $!jf_animationInterfaceArray[$index].previousFrame_0();
        }
        }
    }
    method nextFrame_0() {
        {
            my $index = $!jf_animationInterfaceArray.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $!jf_animationInterfaceArray[$index].nextFrame_0();
        }
        }
    }
    method setSequence_1($sequence is copy) {
    }
    method getSequence_0() {
        return JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0();
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        {
            my $index = $!jf_animationInterfaceArray.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $!jf_animationInterfaceArray[$index].paintXY_3($graphics, $x, $y);
        }
        }
    }
    method paintThreedXYZ_4($graphics is copy, $x is copy, $y is copy, $z is copy) {
        {
            my $index = $!jf_animationInterfaceArray.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $!jf_animationInterfaceArray[$index].paintThreedXYZ_4($graphics, $x, $y, $z);
        }
        }
    }
    method set_1($gl is copy) {
        {
            my $index = $!jf_animationInterfaceArray.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $!jf_animationInterfaceArray[$index].set_1($gl);
        }
        }
    }
    method getAnimationInterfaceArray_0() {
        return $!jf_animationInterfaceArray;
    }
    method setAnimationInterfaceArray_1($animationInterfaceArray is copy) {
        $!jf_animationInterfaceArray = $animationInterfaceArray;
    }
}


JR.register('org::allbinary::animation::compound::SimultaneousCompoundIndexAnimation', org::allbinary::animation::compound::SimultaneousCompoundIndexAnimation);

