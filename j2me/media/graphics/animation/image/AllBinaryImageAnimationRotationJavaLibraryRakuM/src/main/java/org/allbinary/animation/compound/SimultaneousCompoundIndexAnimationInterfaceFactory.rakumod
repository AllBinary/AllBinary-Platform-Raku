# Generated Code Do Not Modify
# package org.allbinary.animation.compound
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::AnimationInterfaceFactoryInterface;
my $jci_SimultaneousCompoundIndexAnimationInterfaceFactory;

class org::allbinary::animation::compound::SimultaneousCompoundIndexAnimationInterfaceFactory is java::lang::Object does org::allbinary::animation::AnimationInterfaceFactoryInterface {
    has $.jf_basicAnimationInterfaceFactoryInterfaceArray is rw = Any;
    has $.jf_animationBehaviorFactory is rw = Any;

    submethod TWEAK() { $jci_SimultaneousCompoundIndexAnimationInterfaceFactory or org::allbinary::animation::compound::SimultaneousCompoundIndexAnimationInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_SimultaneousCompoundIndexAnimationInterfaceFactory;
        $jci_SimultaneousCompoundIndexAnimationInterfaceFactory = True;
    }

    method initFields_SimultaneousCompoundIndexAnimationInterfaceFactory() {
        self;
    }
    method jinit_SimultaneousCompoundIndexAnimationInterfaceFactory_2($basicAnimationInterfaceFactoryInterfaceArray is copy, $animationBehaviorFactory is copy) {
        self.jinit_Object_0();
        self.initFields_SimultaneousCompoundIndexAnimationInterfaceFactory();
        $!jf_basicAnimationInterfaceFactoryInterfaceArray = $basicAnimationInterfaceFactoryInterfaceArray;
        $!jf_animationBehaviorFactory = $animationBehaviorFactory;
        self;
    }
    method getInstance_1($instanceId is copy) {
        my $size = $!jf_basicAnimationInterfaceFactoryInterfaceArray.elems;
        my $animationInterfaceArray = JR.newArray($size, Any);
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $animationInterfaceArray[$index] = $!jf_basicAnimationInterfaceFactoryInterfaceArray[$index].getInstance_1($instanceId);
        }
        }
        return self.getOrCreate_1($animationInterfaceArray);
    }
    method getOrCreate_1($animationInterfaceArray is copy) {
        return JR.c('org::allbinary::animation::compound::SimultaneousCompoundIndexAnimation').new.jinit_SimultaneousCompoundIndexAnimation_2($animationInterfaceArray, $!jf_animationBehaviorFactory.getOrCreateInstance_0());
    }
    method getBasicAnimationInterfaceFactoryInterfaceArray_0() {
        return $!jf_basicAnimationInterfaceFactoryInterfaceArray;
    }
    method setInitialScale_1($scaleProperties is copy) {
    }
}


JR.register('org::allbinary::animation::compound::SimultaneousCompoundIndexAnimationInterfaceFactory', org::allbinary::animation::compound::SimultaneousCompoundIndexAnimationInterfaceFactory);

