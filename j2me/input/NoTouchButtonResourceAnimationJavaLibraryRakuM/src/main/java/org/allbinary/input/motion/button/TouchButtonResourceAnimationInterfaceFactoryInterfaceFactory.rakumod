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

