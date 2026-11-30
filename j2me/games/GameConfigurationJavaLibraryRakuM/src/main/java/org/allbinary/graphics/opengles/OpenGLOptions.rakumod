# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLOptions;

class org::allbinary::graphics::opengles::OpenGLOptions is java::lang::Object {

    submethod TWEAK() { $jci_OpenGLOptions or org::allbinary::graphics::opengles::OpenGLOptions.jclinit; }

    method jclinit() {
        return if $jci_OpenGLOptions;
        $jci_OpenGLOptions = True;
    }

    method initFields_OpenGLOptions() {
        self;
    }

    method jinit_OpenGLOptions_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLOptions();
        self;
    }
    method init_0() {
        my $openGLFeatureFactory = JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0();
        if (JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isFeature_1($openGLFeatureFactory.jf_OPENGL_OPTIONS)) {
            my $openGLMultipleList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $openGLMultipleList.add_1($openGLFeatureFactory.jf_OPENGL);
            JR.c('org::allbinary::game::configuration::feature::GameFeatureChoiceGroups').getMultipleInstance_0().add_2('OpenGL (Complete Restart)', $openGLMultipleList);
            my $openGLVersionSelectorMultipleList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $openGLVersionSelectorMultipleList.add_1($openGLFeatureFactory.jf_OPENGL_AUTO_SELECT);
            $openGLVersionSelectorMultipleList.add_1($openGLFeatureFactory.jf_OPENGL_MINIMUM);
            JR.c('org::allbinary::game::configuration::feature::GameFeatureChoiceGroups').getExclusiveInstance_0().add_2('OpenGL Version Selector', $openGLVersionSelectorMultipleList);
            my $openGLImageColorMultipleList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $openGLImageColorMultipleList.add_1($openGLFeatureFactory.jf_IMAGE_COLOR_DEPTH_4444);
            $openGLImageColorMultipleList.add_1($openGLFeatureFactory.jf_IMAGE_COLOR_DEPTH_8888);
            JR.c('org::allbinary::game::configuration::feature::GameFeatureChoiceGroups').getExclusiveInstance_0().add_2('OpenGL Image Color RGBA', $openGLImageColorMultipleList);
        }
    }
}


JR.register('org::allbinary::graphics::opengles::OpenGLOptions', org::allbinary::graphics::opengles::OpenGLOptions);

