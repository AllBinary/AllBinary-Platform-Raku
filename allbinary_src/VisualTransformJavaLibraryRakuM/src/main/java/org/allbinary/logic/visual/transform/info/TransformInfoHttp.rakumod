# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::info::TransformInfo;
need org::allbinary::logic::visual::transform::info::TransformInfoHttpInterface;
my $jci_TransformInfoHttp;

class org::allbinary::logic::visual::transform::info::TransformInfoHttp is org::allbinary::logic::visual::transform::info::TransformInfo does org::allbinary::logic::visual::transform::info::TransformInfoHttpInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_abContext is rw = Any;

    submethod TWEAK() { $jci_TransformInfoHttp or org::allbinary::logic::visual::transform::info::TransformInfoHttp.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoHttp;
        $jci_TransformInfoHttp = True;
        org::allbinary::logic::visual::transform::info::TransformInfo.jclinit;
    }

    method initFields_TransformInfoHttp() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    multi method jinit_TransformInfoHttp_3($propertiesHashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }, $pageContext is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::jsp::PageContext')) }, Bool $crud is copy) {
        self.jinit_TransformInfo_0();
        self.initFields_TransformInfoHttp();
        $!jf_abContext = JR.c('org::allbinary::business::context::AbContext').new.jinit_AbContext_2($propertiesHashMap, $pageContext);
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('Properties HashMap: ') ~ JR.s($propertiesHashMap.toString_0())), self, 'Constructor(HashMap, PageContext, boolean)');
        }
        self.override_1($propertiesHashMap);
        self;
    }
    multi method jinit_TransformInfoHttp_3($request is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::http::HttpServletRequest')) }, $propertiesHashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }, $pageContext is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::jsp::PageContext')) }) {
        self.jinit_TransformInfo_0();
        self.initFields_TransformInfoHttp();
        $!jf_abContext = JR.c('org::allbinary::business::context::AbContext').new.jinit_AbContext_2($propertiesHashMap, $pageContext);
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('Properties HashMap: ') ~ JR.s($propertiesHashMap.toString_0())), self, 'Constructor(HttpServletRequest, HashMap, PageContext)');
        }
        self.set_1(JR.c('org::allbinary::logic::communication::http::request::RequestParams').new.jinit_RequestParams_1($request).toHashMap_0());
        self.override_1($propertiesHashMap);
        self;
    }
    multi method jinit_TransformInfoHttp_3($databaseHashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }, $propertiesHashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }, $pageContext is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::jsp::PageContext')) }) {
        self.jinit_TransformInfo_0();
        self.initFields_TransformInfoHttp();
        $!jf_abContext = JR.c('org::allbinary::business::context::AbContext').new.jinit_AbContext_2($propertiesHashMap, $pageContext);
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('Properties HashMap: ') ~ JR.s($propertiesHashMap.toString_0())), self, 'Constructor(HashMap, HashMap, PageContext)');
        }
        self.set_1($databaseHashMap);
        self;
    }
    method jinit_TransformInfoHttp_2($propertiesHashMap is copy, $pageContext is copy) {
        self.jinit_TransformInfo_0();
        self.initFields_TransformInfoHttp();
        $!jf_abContext = JR.c('org::allbinary::business::context::AbContext').new.jinit_AbContext_2($propertiesHashMap, $pageContext);
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('Properties HashMap: ') ~ JR.s($propertiesHashMap.toString_0())), self, 'Constructor(HashMap, PageContext)');
        }
        self.set_1($propertiesHashMap);
        self;
    }
    method jinit_TransformInfoHttp_1($parentViewOfThisTransformInfoInterface is copy) {
        self.jinit_TransformInfo_0();
        self.initFields_TransformInfoHttp();
        $!jf_abContext = JR.c('org::allbinary::business::context::AbContext').new.jinit_AbContext_2($parentViewOfThisTransformInfoInterface.getPropertiesHashMap_0(), $parentViewOfThisTransformInfoInterface.getPageContext_0());
        self;
    }
    method set_1($hashMap is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('Properties HashMap: ') ~ JR.s($hashMap.toString_0())), self, 'set()');
        }
        my $transformInfoData = JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0();
        self.setName_1($hashMap.get_1($transformInfoData.jf_NAME));
        self.setStoreName_1($hashMap.get_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME));
        self.setObjectFile_1($hashMap.get_1($transformInfoData.jf_OBJECTFILENAME));
        self.setObject_1($hashMap.get_1($transformInfoData.jf_OBJECT));
        my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
        my $objectConfigString = $hashMap.get_1($transformInfoData.jf_OBJECTCONFIG);
        if ($stringValidationUtil.isValidRequired_3($objectConfigString, 10, JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXBLOB)) {
            self.setObjectConfig_1($objectConfigString);
        } else {
            self.setObjectConfig_1(JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfig').new.jinit_TransformInfoObjectConfig_1(self).toString_0());
        }
        if ((!$stringValidationUtil.isEmpty_1($hashMap.get_1($transformInfoData.jf_OBJECTCONFIGFILENAME)))) {
            self.setObjectConfigFile_1($hashMap.get_1($transformInfoData.jf_OBJECTCONFIGFILENAME));
        }
        self.setTemplateFile_1($hashMap.get_1($transformInfoData.jf_TEMPLATEFILENAME));
        self.setTemplate_1($hashMap.get_1($transformInfoData.jf_TEMPLATE));
        self.setDataFile_1($hashMap.get_1($transformInfoData.jf_DATAFILENAME));
        self.setData_1($hashMap.get_1($transformInfoData.jf_DATA));
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORY)) {
            $!jf_logUtil.putF_3(self.log_0(), self, 'set()');
        }
    }
    method getWeblisketSession_0() {
        return $!jf_abContext.getWeblisketSession_0();
    }
    method getPageContext_0() {
        return $!jf_abContext.getPageContext_0();
    }
    method getPropertiesHashMap_0() {
        return $!jf_abContext.getPropertiesHashMap_0();
    }
    method getTemplateFilePath_0() {
        return JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2((JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0()) ~ JR.s(JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_XSLPATH)), self.getTemplateFile_0());
    }
    method getObjectConfigFilePath_0() {
        return JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2((JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0()) ~ JR.s(JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_XSLPATH)), self.getObjectConfigFile_0());
    }
    method getDataFilePath_0() {
        return JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2((JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0()) ~ JR.s(JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_XSLPATH)), self.getDataFile_0());
    }
}


JR.register('org::allbinary::logic::visual::transform::info::TransformInfoHttp', org::allbinary::logic::visual::transform::info::TransformInfoHttp);

