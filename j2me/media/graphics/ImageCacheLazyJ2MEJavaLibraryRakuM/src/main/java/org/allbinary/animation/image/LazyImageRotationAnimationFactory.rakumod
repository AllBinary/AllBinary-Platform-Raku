# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::AnimationInterfaceFactoryInterface;
my $jci_LazyImageRotationAnimationFactory;

class org::allbinary::animation::image::LazyImageRotationAnimationFactory is java::lang::Object does org::allbinary::animation::AnimationInterfaceFactoryInterface {
    has $.jf_layoutIndex is rw = 0;
    has $.jf_animationInterfaceFactoryInterface is rw = Any;
    has $.jf_scaleProperties is rw = Any;

    submethod TWEAK() { $jci_LazyImageRotationAnimationFactory or org::allbinary::animation::image::LazyImageRotationAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_LazyImageRotationAnimationFactory;
        $jci_LazyImageRotationAnimationFactory = True;
    }

    method initFields_LazyImageRotationAnimationFactory() {
        $!jf_scaleProperties = JR.c('org::allbinary::media::ScaleProperties').jsget_instance;
        self;
    }
    method jinit_LazyImageRotationAnimationFactory_3($layoutIndex is copy, $associatedLazyAnimationId is copy, $animationInterfaceFactoryInterface is copy) {
        self.jinit_Object_0();
        self.initFields_LazyImageRotationAnimationFactory();
        $!jf_layoutIndex = $layoutIndex;
        $!jf_animationInterfaceFactoryInterface = $animationInterfaceFactoryInterface;
        JR.c('org::allbinary::image::ImageCacheFactory').getInstance_0().jf_hasAnyLazyAnimationFactories = True;
        if ((JR.same($!jf_animationInterfaceFactoryInterface.jf_animationBehaviorFactory, JR.c('org::allbinary::animation::AnimationBehaviorFactory').getInstance_0()))) {
            JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2('Using default AnimationBehaviorFactory with IndexedAnimationFactory', self);
        }
        self;
    }
    method getInstance_1($instanceId is copy) {
        if ($!jf_animationInterfaceFactoryInterface.getImage_0().isReady_0()) {
            $!jf_animationInterfaceFactoryInterface.setInitialScale_1($!jf_scaleProperties);
            return $!jf_animationInterfaceFactoryInterface.getInstance_1($instanceId);
        } else {
            return JR.c('org::allbinary::animation::image::LazyImageRotationAnimation').new.jinit_LazyImageRotationAnimation_5($!jf_layoutIndex, $instanceId, $!jf_scaleProperties, $!jf_animationInterfaceFactoryInterface, $!jf_animationInterfaceFactoryInterface.jf_animationBehaviorFactory.getOrCreateInstance_0());
        }
    }
    method setInitialScale_1($scaleProperties is copy) {
        $!jf_scaleProperties = $scaleProperties;
    }
}


JR.register('org::allbinary::animation::image::LazyImageRotationAnimationFactory', org::allbinary::animation::image::LazyImageRotationAnimationFactory);

