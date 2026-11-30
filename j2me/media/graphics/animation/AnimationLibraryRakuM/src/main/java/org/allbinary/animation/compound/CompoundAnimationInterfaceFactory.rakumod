# Generated Code Do Not Modify
# package org.allbinary.animation.compound
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::AnimationInterfaceFactoryInterface;
my $jci_CompoundAnimationInterfaceFactory;

class org::allbinary::animation::compound::CompoundAnimationInterfaceFactory is java::lang::Object does org::allbinary::animation::AnimationInterfaceFactoryInterface {
    has $.jf_basicAnimationInterfaceFactoryInterfaceArrayP is rw = Any;
    has $.jf_animationBehaviorFactory is rw = Any;

    submethod TWEAK() { $jci_CompoundAnimationInterfaceFactory or org::allbinary::animation::compound::CompoundAnimationInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_CompoundAnimationInterfaceFactory;
        $jci_CompoundAnimationInterfaceFactory = True;
    }

    method initFields_CompoundAnimationInterfaceFactory() {
        self;
    }
    method jinit_CompoundAnimationInterfaceFactory_2($basicAnimationInterfaceFactoryInterfaceArray is copy, $animationBehaviorFactory is copy) {
        self.jinit_Object_0();
        self.initFields_CompoundAnimationInterfaceFactory();
        $!jf_basicAnimationInterfaceFactoryInterfaceArrayP = $basicAnimationInterfaceFactoryInterfaceArray;
        $!jf_animationBehaviorFactory = $animationBehaviorFactory;
        self;
    }
    method getInstance_1($instanceId is copy) {
        my $size = $!jf_basicAnimationInterfaceFactoryInterfaceArrayP.elems;
        my $animationInterfaceArray = self.createArray_1($size);
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $animationInterfaceArray[$index] = $!jf_basicAnimationInterfaceFactoryInterfaceArrayP[$index].getInstance_1($instanceId);
        }
        }
        return self.createAnimation_1($animationInterfaceArray);
    }
    method createArray_1($size is copy) {
        return JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0().jf_EMPTY_ARRAY;
    }
    method createAnimation_1($animationInterfaceArray is copy) {
        return JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0().getInstance_1(0);
    }
    method getBasicAnimationInterfaceFactoryInterfaceArray_0() {
        return $!jf_basicAnimationInterfaceFactoryInterfaceArrayP;
    }
    method setInitialScale_1($scaleProperties is copy) {
        my $size = $!jf_basicAnimationInterfaceFactoryInterfaceArrayP.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $!jf_basicAnimationInterfaceFactoryInterfaceArrayP[$index].setInitialScale_1($scaleProperties);
        }
        }
    }
}


JR.register('org::allbinary::animation::compound::CompoundAnimationInterfaceFactory', org::allbinary::animation::compound::CompoundAnimationInterfaceFactory);

