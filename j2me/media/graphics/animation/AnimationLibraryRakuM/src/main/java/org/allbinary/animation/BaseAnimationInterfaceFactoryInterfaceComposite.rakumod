# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::AnimationInterfaceFactoryInterface;
my $jci_BaseAnimationInterfaceFactoryInterfaceComposite;

class org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite is java::lang::Object does org::allbinary::animation::AnimationInterfaceFactoryInterface {
    has $.jf_basicAnimationInterfaceFactoryInterfaceArray is rw = Any;

    submethod TWEAK() { $jci_BaseAnimationInterfaceFactoryInterfaceComposite or org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite.jclinit; }

    method jclinit() {
        return if $jci_BaseAnimationInterfaceFactoryInterfaceComposite;
        $jci_BaseAnimationInterfaceFactoryInterfaceComposite = True;
    }

    method initFields_BaseAnimationInterfaceFactoryInterfaceComposite() {
        self;
    }
    method jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1($basicAnimationInterfaceFactoryInterfaceArray is copy) {
        self.jinit_Object_0();
        self.initFields_BaseAnimationInterfaceFactoryInterfaceComposite();
        $!jf_basicAnimationInterfaceFactoryInterfaceArray = $basicAnimationInterfaceFactoryInterfaceArray;
        self;
    }
    method getInstance_1($instanceId is copy) {
        return JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0().getInstance_1(0);
    }
    method getBasicAnimationInterfaceFactoryInterfaceArray_0() {
        return $!jf_basicAnimationInterfaceFactoryInterfaceArray;
    }
    method setBasicAnimationInterfaceFactoryInterfaceArray_1($basicAnimationInterfaceFactoryInterfaceArray is copy) {
        $!jf_basicAnimationInterfaceFactoryInterfaceArray = $basicAnimationInterfaceFactoryInterfaceArray;
    }
    method setInitialScale_1($scaleProperties is copy) {
    }
}


JR.register('org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite', org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite);

