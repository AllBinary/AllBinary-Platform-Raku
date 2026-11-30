# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.game
use v6.d;
need JR;
need java::lang::Object;
my $jci_GraphicsAnalysisUtil;
my $jsf_GraphicsAnalysisUtil__MAX = 122;

class org::allbinary::input::automation::module::game::GraphicsAnalysisUtil is java::lang::Object {

    submethod TWEAK() { $jci_GraphicsAnalysisUtil or org::allbinary::input::automation::module::game::GraphicsAnalysisUtil.jclinit; }

    method jclinit() {
        return if $jci_GraphicsAnalysisUtil;
        $jci_GraphicsAnalysisUtil = True;
    }
    method jsget_MAX() is rw { $jci_GraphicsAnalysisUtil or org::allbinary::input::automation::module::game::GraphicsAnalysisUtil.jclinit; $jsf_GraphicsAnalysisUtil__MAX }

    method initFields_GraphicsAnalysisUtil() {
        self;
    }
    method jinit_GraphicsAnalysisUtil_0() {
        self.jinit_Object_0();
        self.initFields_GraphicsAnalysisUtil();
        self;
    }
    method getNominator_4($bufferedImage is copy, $min_x is copy, $max_x is copy, $y is copy) {
        $jci_GraphicsAnalysisUtil or org::allbinary::input::automation::module::game::GraphicsAnalysisUtil.jclinit;
        {
            my $index = $max_x.intValue_0();
            loop (; ($index > $min_x.intValue_0()); $index = JR.i32($index - 1)) {
            my $colorInteger = JR.c('java::lang::Integer').valueOf_1($bufferedImage.getRGB_2($index, $y.intValue_0()));
            my $automaticCacheInterface = JR.c('org::allbinary::graphics::color::ColorCacheFactory').getInstance_0();
            my $colorCacheable = $automaticCacheInterface.get_1($colorInteger);
            my $color = $colorCacheable.getColor_0();
            if (((($color.getRed_0() < $jsf_GraphicsAnalysisUtil__MAX) && ($color.getGreen_0() < $jsf_GraphicsAnalysisUtil__MAX)) && ($color.getBlue_0() < $jsf_GraphicsAnalysisUtil__MAX))) {
            } else {
                return JR.d(JR.i32($index - $min_x.intValue_0()));
            }
        }
        }
        return 0.0e0;
    }
}


JR.register('org::allbinary::input::automation::module::game::GraphicsAnalysisUtil', org::allbinary::input::automation::module::game::GraphicsAnalysisUtil);

