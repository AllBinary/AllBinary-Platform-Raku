# Generated Code Do Not Modify
# package org.allbinary.canvas
use v6.d;
need JR;
need java::lang::Object;
my $jci_SpecialMessageUtil;
my $jsf_SpecialMessageUtil__SINGLETON = Any;

class org::allbinary::canvas::SpecialMessageUtil is java::lang::Object {

    submethod TWEAK() { $jci_SpecialMessageUtil or org::allbinary::canvas::SpecialMessageUtil.jclinit; }

    method jclinit() {
        return if $jci_SpecialMessageUtil;
        $jci_SpecialMessageUtil = True;
        $jsf_SpecialMessageUtil__SINGLETON = JR.c('org::allbinary::canvas::SpecialMessageUtil').new.jinit_SpecialMessageUtil_0();
    }
    method jsget_SINGLETON() is rw { $jci_SpecialMessageUtil or org::allbinary::canvas::SpecialMessageUtil.jclinit; $jsf_SpecialMessageUtil__SINGLETON }

    method initFields_SpecialMessageUtil() {
        self;
    }

    method jinit_SpecialMessageUtil_0() {
        self.jinit_Object_0();
        self.initFields_SpecialMessageUtil();
        self;
    }
    method getInstance_0() {
        $jci_SpecialMessageUtil or org::allbinary::canvas::SpecialMessageUtil.jclinit;
        return $jsf_SpecialMessageUtil__SINGLETON;
    }
    method get_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(JR.c('org::allbinary::system::Memory').getInfo_0());
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
        $stringBuffer.append_1(JR.c('org::allbinary::canvas::GameStatisticsFactory').getInstance_0().toString_0());
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
        $stringBuffer.append_1(' Option: ');
        if (JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isDefault_1(JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0().jf_OPENGL_AUTO_SELECT)) {
            $stringBuffer.append_1(JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0().jf_OPENGL_AUTO_SELECT.getName_0());
        } else {
            $stringBuffer.append_1(JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0().jf_OPENGL_MINIMUM.getName_0());
        }
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::canvas::SpecialMessageUtil', org::allbinary::canvas::SpecialMessageUtil);

