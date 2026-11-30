# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::info::TransformInfoHttp;
my $jci_TransformInfoHttpContext;

class org::allbinary::logic::visual::transform::info::TransformInfoHttpContext is org::allbinary::logic::visual::transform::info::TransformInfoHttp {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_TransformInfoHttpContext or org::allbinary::logic::visual::transform::info::TransformInfoHttpContext.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoHttpContext;
        $jci_TransformInfoHttpContext = True;
        org::allbinary::logic::visual::transform::info::TransformInfoHttp.jclinit;
    }

    method initFields_TransformInfoHttpContext() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_TransformInfoHttpContext_3($databaseHashMap is copy, $propertiesHashMap is copy, $pageContext is copy) {
        self.jinit_TransformInfoHttp_3($databaseHashMap, $propertiesHashMap, $pageContext);
        self.initFields_TransformInfoHttpContext();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Database HashMap: ');
            $stringBuffer.append_1($databaseHashMap.toString_0());
            $stringBuffer.append_1("\nProperties HashMap: ");
            $stringBuffer.append_1($propertiesHashMap.toString_0());
            $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, self.jf_commonStrings.jf_CONSTRUCTOR);
        }
        self.setStoreName_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        self;
    }
    method jinit_TransformInfoHttpContext_2($propertiesHashMap is copy, $pageContext is copy) {
        self.jinit_TransformInfoHttp_2($propertiesHashMap, $pageContext);
        self.initFields_TransformInfoHttpContext();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('Properties HashMap: ') ~ JR.s($propertiesHashMap.toString_0())), self, self.jf_commonStrings.jf_CONSTRUCTOR);
        }
        self.setStoreName_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        self;
    }
    method getPath_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0());
        $stringBuffer.append_1(JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_XSLPATH);
        $stringBuffer.append_1(JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_INSTALLPATH);
        $stringBuffer.append_1(self.getStoreName_0());
        $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR);
        return $stringBuffer.toString_0();
    }
    method getTemplateFilePath_0() {
        return JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2(self.getPath_0(), self.getTemplateFile_0());
    }
    method getObjectConfigFilePath_0() {
        return JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2(self.getPath_0(), self.getObjectConfigFile_0());
    }
    method getDataFilePath_0() {
        return JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2(self.getPath_0(), self.getDataFile_0());
    }
}


JR.register('org::allbinary::logic::visual::transform::info::TransformInfoHttpContext', org::allbinary::logic::visual::transform::info::TransformInfoHttpContext);

