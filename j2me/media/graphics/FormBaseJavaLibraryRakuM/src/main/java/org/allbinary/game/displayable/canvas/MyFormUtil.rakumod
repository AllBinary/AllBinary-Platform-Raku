# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
my $jci_MyFormUtil;
my $jsf_MyFormUtil__instance = Any;

class org::allbinary::game::displayable::canvas::MyFormUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_popupMenuRectangle is rw = Any;

    submethod TWEAK() { $jci_MyFormUtil or org::allbinary::game::displayable::canvas::MyFormUtil.jclinit; }

    method jclinit() {
        return if $jci_MyFormUtil;
        $jci_MyFormUtil = True;
        $jsf_MyFormUtil__instance = JR.c('org::allbinary::game::displayable::canvas::MyFormUtil').new.jinit_MyFormUtil_0();
    }
    method jsget_instance() is rw { $jci_MyFormUtil or org::allbinary::game::displayable::canvas::MyFormUtil.jclinit; $jsf_MyFormUtil__instance }

    method initFields_MyFormUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_popupMenuRectangle = JR.c('org::allbinary::graphics::RectangleFactory').jsget_SINGLETON;
        self;
    }

    method jinit_MyFormUtil_0() {
        self.jinit_Object_0();
        self.initFields_MyFormUtil();
        self;
    }
    method getInstance_0() {
        $jci_MyFormUtil or org::allbinary::game::displayable::canvas::MyFormUtil.jclinit;
        return $jsf_MyFormUtil__instance;
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        my $displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        my $isOpenGL = $features.isDefault_1(JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0().jf_OPENGL);
        my $TOTAL_CHAR_WIDTH = ((JR.c('org::allbinary::graphics::threed::SWTJOGLProcessor').getInstance_0().isJOGL_0() && $isOpenGL) ?? 2 !! 3);
        my $width = JR.c('org::allbinary::graphics::font::MyFontProcessor').defaultStringWidth_2($font, $TOTAL_CHAR_WIDTH);
        my $pointFactory = JR.c('org::allbinary::graphics::PointFactory').getInstance_0();
        if (($displayInfo.getLastHeight_0() < 320)) {
            $!jf_popupMenuRectangle = JR.c('org::allbinary::graphics::Rectangle').new.jinit_Rectangle_3($pointFactory.createXY_2(0, 25), $width, JR.i32((JR.i32($font.getHeight_0() * 4)) + 2));
        } else {
            $!jf_popupMenuRectangle = JR.c('org::allbinary::graphics::Rectangle').new.jinit_Rectangle_3($pointFactory.createXY_2(0, JR.i32($displayInfo.getLastHalfHeight_0() - 70)), $width, (JR.i32($font.getHeight_0() * 5)));
        }
    }
    method getPopupMenuRectangle_0() {
        return $!jf_popupMenuRectangle;
    }
}


JR.register('org::allbinary::game::displayable::canvas::MyFormUtil', org::allbinary::game::displayable::canvas::MyFormUtil);

