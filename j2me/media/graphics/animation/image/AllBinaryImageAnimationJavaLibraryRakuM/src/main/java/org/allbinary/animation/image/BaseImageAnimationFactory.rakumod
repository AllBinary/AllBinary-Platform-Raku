# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::AnimationInterfaceFactoryInterface;
my $jci_BaseImageAnimationFactory;

class org::allbinary::animation::image::BaseImageAnimationFactory is java::lang::Object does org::allbinary::animation::AnimationInterfaceFactoryInterface {
    has $.jf_animationFactoryImageScaleUtil is rw = Any;
    has $.jf_image is rw = Any;
    has $.jf_animationBehaviorFactory is rw = Any;
    has $.jf_sequenceArray is rw = Any;
    has $.jf_animationFactoryInitializationVisitor is rw = Any;
    has $.jf_scaleProperties is rw = Any;

    submethod TWEAK() { $jci_BaseImageAnimationFactory or org::allbinary::animation::image::BaseImageAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_BaseImageAnimationFactory;
        $jci_BaseImageAnimationFactory = True;
    }

    method initFields_BaseImageAnimationFactory() {
        $!jf_animationFactoryImageScaleUtil = JR.c('org::allbinary::image::AnimationFactoryImageScaleUtil').getInstance_0();
        $!jf_scaleProperties = JR.c('org::allbinary::media::ScaleProperties').jsget_instance;
        self;
    }
    method createFactoryBase_5($image is copy, $sequenceArray is copy, $width is copy, $height is copy, $animationBehaviorFactory is copy) {
        $jci_BaseImageAnimationFactory or org::allbinary::animation::image::BaseImageAnimationFactory.jclinit;
        return JR.c('org::allbinary::animation::image::BaseImageAnimationFactory').new.jinit_BaseImageAnimationFactory_7($image, $sequenceArray, $width, $height, 0, 0, $animationBehaviorFactory);
    }
    method jinit_BaseImageAnimationFactory_7($image is copy, $sequenceArray is copy, $width is copy, $height is copy, $dx is copy, $dy is copy, $animationBehaviorFactory is copy) {
        self.jinit_Object_0();
        self.initFields_BaseImageAnimationFactory();
        $!jf_animationFactoryInitializationVisitor = JR.c('org::allbinary::animation::image::AnimationFactoryInitializationVisitor').new.jinit_AnimationFactoryInitializationVisitor_0();
        $!jf_image = $image;
        $!jf_animationFactoryInitializationVisitor.jf_width = $width;
        $!jf_animationFactoryInitializationVisitor.jf_height = $height;
        $!jf_animationBehaviorFactory = $animationBehaviorFactory;
        $!jf_sequenceArray = $sequenceArray;
        $!jf_animationFactoryInitializationVisitor.jf_dx = $dx;
        $!jf_animationFactoryInitializationVisitor.jf_dy = $dy;
        self;
    }
    method getInstance_1($instanceId is copy) {
        return JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0().getInstance_1($instanceId);
    }
    method getImage_0() {
        return $!jf_image;
    }
    method getSequenceArray_0() {
        return $!jf_sequenceArray;
    }
    method setInitialScale_1($scaleProperties is copy) {
        $!jf_scaleProperties = $scaleProperties;
        if ($!jf_scaleProperties.jf_shouldScale) {
            $!jf_scaleProperties.jf_scaleWidth = JR.d2i((JR.f32(JR.f32($!jf_animationFactoryInitializationVisitor.jf_width) * $!jf_scaleProperties.jf_scaleX)));
            $!jf_scaleProperties.jf_scaleHeight = JR.d2i((JR.f32(JR.f32($!jf_animationFactoryInitializationVisitor.jf_height) * $!jf_scaleProperties.jf_scaleY)));
        } else {
        }
    }
    method getAnimationFactoryInitializationVisitorP_0() {
        return $!jf_animationFactoryInitializationVisitor;
    }
    method getScalePropertiesP_0() {
        return $!jf_scaleProperties;
    }
    method toString_0() {
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        my $commonLabels = JR.c('org::allbinary::string::CommonLabels').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.java::lang::Object::toString_0());
        $stringBuffer.append_1($commonLabels.jf_HEIGHT_LABEL);
        $stringBuffer.appendint_1($!jf_image.getHeight_0());
        $stringBuffer.append_1($commonSeps.jf_SPACE);
        $stringBuffer.append_1($!jf_animationFactoryInitializationVisitor.toString_0());
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::animation::image::BaseImageAnimationFactory', org::allbinary::animation::image::BaseImageAnimationFactory);

