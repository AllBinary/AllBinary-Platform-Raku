# Generated Code Do Not Modify
# package org.allbinary.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ChoiceGroupImageUtil;
my $jsf_ChoiceGroupImageUtil__instance = Any;

class org::allbinary::image::ChoiceGroupImageUtil is java::lang::Object {

    submethod TWEAK() { $jci_ChoiceGroupImageUtil or org::allbinary::image::ChoiceGroupImageUtil.jclinit; }

    method jclinit() {
        return if $jci_ChoiceGroupImageUtil;
        $jci_ChoiceGroupImageUtil = True;
        $jsf_ChoiceGroupImageUtil__instance = JR.c('org::allbinary::image::ChoiceGroupImageUtil').new.jinit_ChoiceGroupImageUtil_0();
    }
    method jsget_instance() is rw { $jci_ChoiceGroupImageUtil or org::allbinary::image::ChoiceGroupImageUtil.jclinit; $jsf_ChoiceGroupImageUtil__instance }

    method initFields_ChoiceGroupImageUtil() {
        self;
    }

    method jinit_ChoiceGroupImageUtil_0() {
        self.jinit_Object_0();
        self.initFields_ChoiceGroupImageUtil();
        self;
    }
    method getInstance_0() {
        $jci_ChoiceGroupImageUtil or org::allbinary::image::ChoiceGroupImageUtil.jclinit;
        return $jsf_ChoiceGroupImageUtil__instance;
    }
    method init_0() {
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        my $choiceGroupFactory = JR.c('javax::microedition::lcdui::ChoiceGroupImageFactory').getInstance_0();
        my $imageArray = $choiceGroupFactory.getImageArray_0();
        if ($features.isDefault_1(JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0().jf_OPENGL)) {
            my $preResourceImageUtil = JR.c('org::allbinary::image::PreResourceImageUtil').getInstance_0();
            my $size = $imageArray.elems;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $imageArray[$index] = $preResourceImageUtil.encapsulate_1($imageArray[$index]);
            }
            }
            $choiceGroupFactory.init_1($imageArray);
        }
    }
    multi method update_1($gl is copy where { !.defined || JR.instanceOf($_, JR.c('javax::microedition::khronos::opengles::GL')) }) {
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        my $choiceGroupFactory = JR.c('javax::microedition::lcdui::ChoiceGroupImageFactory').getInstance_0();
        my $imageArray = $choiceGroupFactory.getImageArray_0();
        if ($features.isDefault_1(JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0().jf_OPENGL)) {
            my $preResourceImageUtil = JR.c('org::allbinary::image::PreResourceImageUtil').getInstance_0();
            my $size = $imageArray.elems;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $preResourceImageUtil.updateGL_2($gl, $imageArray[$index]);
            }
            }
        }
        $choiceGroupFactory.init_1($imageArray);
    }
    multi method update_1($graphics is copy where { !.defined || JR.instanceOf($_, JR.c('javax::microedition::lcdui::Graphics')) }) {
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        my $choiceGroupFactory = JR.c('javax::microedition::lcdui::ChoiceGroupImageFactory').getInstance_0();
        my $imageArray = $choiceGroupFactory.getImageArray_0();
        if ($features.isDefault_1(JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0().jf_OPENGL)) {
            my $preResourceImageUtil = JR.c('org::allbinary::image::PreResourceImageUtil').getInstance_0();
            my $size = $imageArray.elems;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $preResourceImageUtil.update_2($graphics, $imageArray[$index]);
            }
            }
        }
        $choiceGroupFactory.init_1($imageArray);
    }
}


JR.register('org::allbinary::image::ChoiceGroupImageUtil', org::allbinary::image::ChoiceGroupImageUtil);

