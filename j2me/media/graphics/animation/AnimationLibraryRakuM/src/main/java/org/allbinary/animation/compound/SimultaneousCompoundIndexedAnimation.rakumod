# Generated Code Do Not Modify
# package org.allbinary.animation.compound
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::IndexedAnimation;
my $jci_SimultaneousCompoundIndexedAnimation;

class org::allbinary::animation::compound::SimultaneousCompoundIndexedAnimation is org::allbinary::animation::IndexedAnimation {
    has $.jf_animationInterfaceArray is rw = Any;

    submethod TWEAK() { $jci_SimultaneousCompoundIndexedAnimation or org::allbinary::animation::compound::SimultaneousCompoundIndexedAnimation.jclinit; }

    method jclinit() {
        return if $jci_SimultaneousCompoundIndexedAnimation;
        $jci_SimultaneousCompoundIndexedAnimation = True;
        org::allbinary::animation::IndexedAnimation.jclinit;
    }

    method initFields_SimultaneousCompoundIndexedAnimation() {
        self;
    }
    method jinit_SimultaneousCompoundIndexedAnimation_2($animationInterfaceArray is copy, $animationBehavior is copy) {
        self.jinit_IndexedAnimation_1($animationBehavior);
        self.initFields_SimultaneousCompoundIndexedAnimation();
        $!jf_animationInterfaceArray = $animationInterfaceArray;
        self;
    }
    method setFrame_1($frameIndex is copy) {
        my $indexedAnimation = Any;
        {
            my $index = $!jf_animationInterfaceArray.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $indexedAnimation = $!jf_animationInterfaceArray[$index];
            $indexedAnimation.setFrame_1($frameIndex);
        }
        }
    }
    method getFrame_0() {
        my $indexedAnimation = $!jf_animationInterfaceArray[0];
        return $indexedAnimation.getFrame_0();
    }
    method getSize_0() {
        my $indexedAnimation = $!jf_animationInterfaceArray[0];
        return $indexedAnimation.getSize_0();
    }
    method previousFrame_0() {
        my $indexedAnimation = Any;
        {
            my $index = $!jf_animationInterfaceArray.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $indexedAnimation = $!jf_animationInterfaceArray[$index];
            $indexedAnimation.previousFrame_0();
        }
        }
    }
    method setSequence_1($sequence is copy) {
    }
    method getSequence_0() {
        return JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0();
    }
    method nextFrame_0() {
        {
            my $index = $!jf_animationInterfaceArray.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $!jf_animationInterfaceArray[$index].nextFrame_0();
        }
        }
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        my $size = $!jf_animationInterfaceArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $!jf_animationInterfaceArray[$index].paintXY_3($graphics, $x, $y);
        }
        }
    }
    method paintThreedXYZ_4($graphics is copy, $x is copy, $y is copy, $z is copy) {
        my $size = $!jf_animationInterfaceArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $!jf_animationInterfaceArray[$index].paintThreedXYZ_4($graphics, $x, $y, $z);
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


JR.register('org::allbinary::animation::compound::SimultaneousCompoundIndexedAnimation', org::allbinary::animation::compound::SimultaneousCompoundIndexedAnimation);

