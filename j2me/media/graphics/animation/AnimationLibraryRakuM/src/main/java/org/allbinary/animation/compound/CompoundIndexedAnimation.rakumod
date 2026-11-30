# Generated Code Do Not Modify
# package org.allbinary.animation.compound
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::IndexedAnimation;
need org::allbinary::animation::compound::CompoundAnimationInterface;
my $jci_CompoundIndexedAnimation;

class org::allbinary::animation::compound::CompoundIndexedAnimation is org::allbinary::animation::IndexedAnimation does org::allbinary::animation::compound::CompoundAnimationInterface {
    has $.jf_circularIndexUtil is rw = Any;
    has $.jf_animationInterfaceArray is rw = Any;

    submethod TWEAK() { $jci_CompoundIndexedAnimation or org::allbinary::animation::compound::CompoundIndexedAnimation.jclinit; }

    method jclinit() {
        return if $jci_CompoundIndexedAnimation;
        $jci_CompoundIndexedAnimation = True;
        org::allbinary::animation::IndexedAnimation.jclinit;
    }

    method initFields_CompoundIndexedAnimation() {
        self;
    }
    method jinit_CompoundIndexedAnimation_2($animationInterfaceArray is copy, $animationBehavior is copy) {
        self.jinit_IndexedAnimation_1($animationBehavior);
        self.initFields_CompoundIndexedAnimation();
        $!jf_animationInterfaceArray = $animationInterfaceArray;
        $!jf_circularIndexUtil = JR.c('org::allbinary::util::CircularIndexUtil').createInstance_1($!jf_animationInterfaceArray.elems);
        self;
    }
    method setFrame_1($index is copy) {
        my $indexedAnimation = $!jf_animationInterfaceArray[$!jf_circularIndexUtil.getIndex_0()];
        $indexedAnimation.setFrame_1($index);
    }
    method getFrame_0() {
        my $indexedAnimation = $!jf_animationInterfaceArray[$!jf_circularIndexUtil.getIndex_0()];
        return $indexedAnimation.getFrame_0();
    }
    method getSize_0() {
        my $indexedAnimation = $!jf_animationInterfaceArray[$!jf_circularIndexUtil.getIndex_0()];
        return $indexedAnimation.getSize_0();
    }
    method previousFrame_0() {
        my $indexedAnimation = $!jf_animationInterfaceArray[$!jf_circularIndexUtil.getIndex_0()];
        $indexedAnimation.previousFrame_0();
    }
    method setSequence_1($sequence is copy) {
    }
    method getSequence_0() {
        return JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0();
    }
    method nextFrame_0() {
        $!jf_animationInterfaceArray[$!jf_circularIndexUtil.getIndex_0()].nextFrame_0();
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        $!jf_animationInterfaceArray[$!jf_circularIndexUtil.getIndex_0()].paintXY_3($graphics, $x, $y);
    }
    method paintThreedXYZ_4($graphics is copy, $x is copy, $y is copy, $z is copy) {
        $!jf_animationInterfaceArray[$!jf_circularIndexUtil.getIndex_0()].paintThreedXYZ_4($graphics, $x, $y, $z);
    }
    method getCurrentAnimation_0() {
        return $!jf_animationInterfaceArray[$!jf_circularIndexUtil.getIndex_0()];
    }
    method nextAnimation_0() {
        my $frame = self.getFrame_0();
        $!jf_circularIndexUtil.next_0();
        self.setFrame_1($frame);
    }
    method previousAnimation_0() {
        my $frame = self.getFrame_0();
        $!jf_circularIndexUtil.previous_0();
        self.setFrame_1($frame);
    }
    method setAnimation_1($index is copy) {
        my $frame = self.getFrame_0();
        $!jf_circularIndexUtil.setIndex_1($index);
        self.setFrame_1($frame);
    }
    method getAnimationInterfaceArray_0() {
        return $!jf_animationInterfaceArray;
    }
    method setAnimationInterfaceArray_1($animationInterfaceArray is copy) {
        $!jf_animationInterfaceArray = $animationInterfaceArray;
    }
    method set_1($gl is copy) {
        {
            my $index = $!jf_animationInterfaceArray.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $!jf_animationInterfaceArray[$index].set_1($gl);
        }
        }
    }
}


JR.register('org::allbinary::animation::compound::CompoundIndexedAnimation', org::allbinary::animation::compound::CompoundIndexedAnimation);

