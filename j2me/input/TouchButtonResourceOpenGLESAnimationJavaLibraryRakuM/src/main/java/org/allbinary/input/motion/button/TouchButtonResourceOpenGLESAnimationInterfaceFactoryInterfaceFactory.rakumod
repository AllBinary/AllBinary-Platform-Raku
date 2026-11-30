# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::button::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory;
my $jci_TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory;

class org::allbinary::input::motion::button::TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory is org::allbinary::input::motion::button::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory {

    submethod TWEAK() { $jci_TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory or org::allbinary::input::motion::button::TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory;
        $jci_TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory = True;
        org::allbinary::input::motion::button::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jclinit;
    }

    method initFields_TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory() {
        self;
    }
    method jinit_TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory_0() {
        self.jinit_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_1('OpenGL TouchButton Animations');
        self.initFields_TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory();
        self;
    }
    method init_1($level is copy) {
        self.org::allbinary::input::motion::button::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory::initImageCache_2(JR.c('org::allbinary::image::opengles::OpenGLImageCacheFactory').getInstance_0(), $level);
    }
    method isFeature_0() {
        if (JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isDefault_1(JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0().jf_OPENGL)) {
            return True;
        } else {
            return False;
        }
    }
}


JR.register('org::allbinary::input::motion::button::TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory', org::allbinary::input::motion::button::TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory);

