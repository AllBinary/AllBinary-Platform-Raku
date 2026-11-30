# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
use v6.d;
need JR;
need java::lang::Object;
my $jci_ColorFromEventUtil;
my $jsf_ColorFromEventUtil__instance = Any;

class org::allbinary::media::graphics::geography::map::ColorFromEventUtil is java::lang::Object {
    has $.jf_YELLOW is rw = Any;
    has $.jf_COLOR_INT is rw = 0;

    submethod TWEAK() { $jci_ColorFromEventUtil or org::allbinary::media::graphics::geography::map::ColorFromEventUtil.jclinit; }

    method jclinit() {
        return if $jci_ColorFromEventUtil;
        $jci_ColorFromEventUtil = True;
        $jsf_ColorFromEventUtil__instance = JR.c('org::allbinary::media::graphics::geography::map::ColorFromEventUtil').new.jinit_ColorFromEventUtil_0();
    }
    method jsget_instance() is rw { $jci_ColorFromEventUtil or org::allbinary::media::graphics::geography::map::ColorFromEventUtil.jclinit; $jsf_ColorFromEventUtil__instance }

    method initFields_ColorFromEventUtil() {
        $!jf_YELLOW = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_YELLOW;
        $!jf_COLOR_INT = $!jf_YELLOW.intValue_0();
        self;
    }

    method jinit_ColorFromEventUtil_0() {
        self.jinit_Object_0();
        self.initFields_ColorFromEventUtil();
        self;
    }
    method getInstance_0() {
        $jci_ColorFromEventUtil or org::allbinary::media::graphics::geography::map::ColorFromEventUtil.jclinit;
        return $jsf_ColorFromEventUtil__instance;
    }
    method getForegroundColor_1($gameCanvasInterface is copy) {
        my $color = $!jf_YELLOW;
        my $geographicMapCompositeInterface = $gameCanvasInterface.getLayerManager_0();
        my $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        if ((($geographicMapInterface).defined)) {
            my $foregroundBasicColor = $geographicMapInterface.getForegroundBasicColor_0();
            $color = $foregroundBasicColor;
        }
        return $color;
    }
}


JR.register('org::allbinary::media::graphics::geography::map::ColorFromEventUtil', org::allbinary::media::graphics::geography::map::ColorFromEventUtil);

