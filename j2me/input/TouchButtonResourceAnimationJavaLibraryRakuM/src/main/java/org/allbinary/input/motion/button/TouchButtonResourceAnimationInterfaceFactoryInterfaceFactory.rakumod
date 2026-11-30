# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory;
my $jci_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory;

class org::allbinary::input::motion::button::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory is org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory {

    submethod TWEAK() { $jci_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory or org::allbinary::input::motion::button::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory;
        $jci_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory = True;
        org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory.jclinit;
    }

    method initFields_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory() {
        self;
    }
    method createFactory_0() {
        $jci_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory or org::allbinary::input::motion::button::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jclinit;
        return JR.c('org::allbinary::input::motion::button::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory').new.jinit_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_1('TouchButton Animations');
    }
    method jinit_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_1($name is copy) {
        self.jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory_4($name, JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0(), JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0(), JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0());
        self.initFields_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory();
        self;
    }
    method init_1($level is copy) {
        self.initImageCache_2(JR.c('org::allbinary::image::ImageCacheFactory').getInstance_0(), $level);
    }
    method initImageCache_2($imageCache is copy, $level is copy) {
        if (self.isInitialized_0()) {
            return;
        }
        my $portion = 140;
        my $loadingString = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.toString_0()).append_1(' Loading: ').toString_0();
        my $index = 0;
        my $progressCanvas = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0();
        $progressCanvas.addPortion_3($portion, $loadingString, JR.postInc('INT', $index, 1));
        my $touchButtonBlankResource = JR.c('org::allbinary::input::motion::button::TouchButtonBlankResource').getInstance_0();
        my $touchButtonGenericActionResource = JR.c('org::allbinary::input::motion::button::TouchButtonGenericActionResource').getInstance_0();
        my $touchButtonStartResource = JR.c('org::allbinary::input::motion::button::TouchButtonStartResource').getInstance_0();
        my $touchButtonUpResource = JR.c('org::allbinary::input::motion::button::TouchButtonUpResource').getInstance_0();
        my $touchButtonDownResource = JR.c('org::allbinary::input::motion::button::TouchButtonDownResource').getInstance_0();
        my $touchButtonTurnLeftResource = JR.c('org::allbinary::input::motion::button::TouchButtonTurnLeftResource').getInstance_0();
        my $touchButtonTurnRightResource = JR.c('org::allbinary::input::motion::button::TouchButtonTurnRightResource').getInstance_0();
        my $touchButtonStrafeLeftResource = JR.c('org::allbinary::input::motion::button::TouchButtonStrafeLeftResource').getInstance_0();
        my $touchButtonStrafeRightResource = JR.c('org::allbinary::input::motion::button::TouchButtonStrafeRightResource').getInstance_0();
        my $touchButtonBlankResourceImage = $imageCache.getWithKey_1($touchButtonBlankResource.jf_RESOURCE);
        my $touchButtonGenericActionResourceImage = $imageCache.getWithKey_1($touchButtonGenericActionResource.jf_RESOURCE);
        my $touchButtonStartResourceImage = $imageCache.getWithKey_1($touchButtonStartResource.jf_RESOURCE);
        my $touchButtonUpResourceImage = $imageCache.getWithKey_1($touchButtonUpResource.jf_RESOURCE);
        my $touchButtonDownResourceImage = $imageCache.getWithKey_1($touchButtonDownResource.jf_RESOURCE);
        my $touchButtonTurnLeftResourceImage = $imageCache.getWithKey_1($touchButtonTurnLeftResource.jf_RESOURCE);
        my $touchButtonTurnRightResourceImage = $imageCache.getWithKey_1($touchButtonTurnRightResource.jf_RESOURCE);
        my $touchButtonStrafeLeftResourceImage = $imageCache.getWithKey_1($touchButtonStrafeLeftResource.jf_RESOURCE);
        my $touchButtonStrafeRightResourceImage = $imageCache.getWithKey_1($touchButtonStrafeRightResource.jf_RESOURCE);
        my $nullAnimationFactory = JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0();
        if (JR.c('org::allbinary::logic::system::os::OperatingSystemFactory').getInstance_0().getOperatingSystemInstance_0().isOverScan_0()) {
            $imageCache.getWithKey_1(JR.c('org::allbinary::input::motion::button::TouchButtonStartResource').getInstance_0().jf_HINT);
        }
        $progressCanvas.addPortion_3($portion, $loadingString, JR.postInc('INT', $index, 1));
        my $imageCompleteUtil = JR.c('org::allbinary::media::image::ImageCompleteUtil').getInstance_0();
        $progressCanvas.addPortion_3($portion, $loadingString, JR.postInc('INT', $index, 1));
        $imageCompleteUtil.waitForImage_2($touchButtonBlankResourceImage, $touchButtonBlankResource.jf_RESOURCE);
        self.add_2($touchButtonBlankResource.jf_RESOURCE, JR.c('org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory').createFactory_2($touchButtonBlankResourceImage, JR.c('org::allbinary::animation::AnimationBehaviorFactory').getInstance_0()));
        self.add_2($touchButtonBlankResource.jf_HINT, $nullAnimationFactory);
        $progressCanvas.addPortion_3($portion, $loadingString, JR.postInc('INT', $index, 1));
        $imageCompleteUtil.waitForImage_2($touchButtonGenericActionResourceImage, $touchButtonGenericActionResource.jf_RESOURCE);
        self.add_2($touchButtonGenericActionResource.jf_RESOURCE, JR.c('org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory').createFactory_2($touchButtonGenericActionResourceImage, JR.c('org::allbinary::animation::AnimationBehaviorFactory').getInstance_0()));
        self.add_2($touchButtonGenericActionResource.jf_HINT, $nullAnimationFactory);
        $progressCanvas.addPortion_3($portion, $loadingString, JR.postInc('INT', $index, 1));
        $imageCompleteUtil.waitForImage_2($touchButtonStartResourceImage, $touchButtonStartResource.jf_RESOURCE);
        self.add_2($touchButtonStartResource.jf_RESOURCE, JR.c('org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory').createFactory_2($touchButtonStartResourceImage, JR.c('org::allbinary::animation::AnimationBehaviorFactory').getInstance_0()));
        $progressCanvas.addPortion_3($portion, $loadingString, JR.postInc('INT', $index, 1));
        $imageCompleteUtil.waitForImage_2($touchButtonUpResourceImage, $touchButtonUpResource.jf_RESOURCE);
        self.add_2($touchButtonUpResource.jf_RESOURCE, JR.c('org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory').createFactory_2($touchButtonUpResourceImage, JR.c('org::allbinary::animation::AnimationBehaviorFactory').getInstance_0()));
        self.add_2($touchButtonUpResource.jf_HINT, $nullAnimationFactory);
        $progressCanvas.addPortion_3($portion, $loadingString, JR.postInc('INT', $index, 1));
        $imageCompleteUtil.waitForImage_2($touchButtonDownResourceImage, $touchButtonDownResource.jf_RESOURCE);
        self.add_2($touchButtonDownResource.jf_RESOURCE, JR.c('org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory').createFactory_2($touchButtonDownResourceImage, JR.c('org::allbinary::animation::AnimationBehaviorFactory').getInstance_0()));
        self.add_2($touchButtonDownResource.jf_HINT, $nullAnimationFactory);
        $progressCanvas.addPortion_3($portion, $loadingString, JR.postInc('INT', $index, 1));
        $imageCompleteUtil.waitForImage_2($touchButtonTurnLeftResourceImage, $touchButtonTurnLeftResource.jf_RESOURCE);
        self.add_2($touchButtonTurnLeftResource.jf_RESOURCE, JR.c('org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory').createFactory_2($touchButtonTurnLeftResourceImage, JR.c('org::allbinary::animation::AnimationBehaviorFactory').getInstance_0()));
        self.add_2($touchButtonTurnLeftResource.jf_HINT, $nullAnimationFactory);
        $progressCanvas.addPortion_3($portion, $loadingString, JR.postInc('INT', $index, 1));
        $imageCompleteUtil.waitForImage_2($touchButtonTurnRightResourceImage, $touchButtonTurnRightResource.jf_RESOURCE);
        self.add_2($touchButtonTurnRightResource.jf_RESOURCE, JR.c('org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory').createFactory_2($touchButtonTurnRightResourceImage, JR.c('org::allbinary::animation::AnimationBehaviorFactory').getInstance_0()));
        self.add_2($touchButtonTurnRightResource.jf_HINT, $nullAnimationFactory);
        $progressCanvas.addPortion_3($portion, $loadingString, JR.postInc('INT', $index, 1));
        $imageCompleteUtil.waitForImage_2($touchButtonStrafeLeftResourceImage, $touchButtonStrafeLeftResource.jf_RESOURCE);
        self.add_2($touchButtonStrafeLeftResource.jf_RESOURCE, JR.c('org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory').createFactory_2($touchButtonStrafeLeftResourceImage, JR.c('org::allbinary::animation::AnimationBehaviorFactory').getInstance_0()));
        self.add_2($touchButtonStrafeLeftResource.jf_HINT, $nullAnimationFactory);
        $progressCanvas.addPortion_3($portion, $loadingString, JR.postInc('INT', $index, 1));
        $imageCompleteUtil.waitForImage_2($touchButtonStrafeRightResourceImage, $touchButtonStrafeRightResource.jf_RESOURCE);
        self.add_2($touchButtonStrafeRightResource.jf_RESOURCE, JR.c('org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory').createFactory_2($touchButtonStrafeRightResourceImage, JR.c('org::allbinary::animation::AnimationBehaviorFactory').getInstance_0()));
        self.add_2($touchButtonStrafeRightResource.jf_HINT, $nullAnimationFactory);
        if (JR.c('org::allbinary::logic::system::os::OperatingSystemFactory').getInstance_0().getOperatingSystemInstance_0().isOverScan_0()) {
            my $touchButtonStartHintResource = $imageCache.getWithKey_1(JR.c('org::allbinary::input::motion::button::TouchButtonStartResource').getInstance_0().jf_HINT);
            self.add_2($touchButtonStartResource.jf_HINT, JR.c('org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory').createFactory_2($touchButtonStartHintResource, JR.c('org::allbinary::animation::AnimationBehaviorFactory').getInstance_0()));
        } else {
            self.add_2($touchButtonStartResource.jf_HINT, $nullAnimationFactory);
        }
        self.org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::init_1($level);
    }
    method isLoadingLevel_1($level is copy) {
        my $resourceLoadingLevelFactory = JR.c('org::allbinary::game::resource::ResourceLoadingLevelFactory').getInstance_0();
        if (($level == $resourceLoadingLevelFactory.jf_LOAD_TOUCH.getLevel_0())) {
            return True;
        } else {
            return self.org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::isLoadingLevel_1($level);
        }
    }
    method isFeature_0() {
        if ((!JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isDefault_1(JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0().jf_OPENGL))) {
            return True;
        } else {
            return False;
        }
    }
}


JR.register('org::allbinary::input::motion::button::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory', org::allbinary::input::motion::button::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory);

