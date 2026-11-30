# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.util
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransformTemplateCustomizerUtil;
my $jsf_TransformTemplateCustomizerUtil__instance = Any;

class org::allbinary::logic::visual::transform::template::util::TransformTemplateCustomizerUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_CUSTOMIZER_NAME is rw = Any;
    has $.jf_BODY_VIEWNAMEKEY is rw = Any;
    has $.jf_TITLE_VIEWNAMEKEY is rw = Any;
    has $.jf_GLOBALS_NEW is rw = Any;
    has $.jf_GLOBALS_INSERT is rw = Any;
    has $.jf_GLOBALS_DELETE is rw = Any;
    has $.jf_GLOBALS_EDIT is rw = Any;
    has $.jf_GLOBALS_UPDATE is rw = Any;

    submethod TWEAK() { $jci_TransformTemplateCustomizerUtil or org::allbinary::logic::visual::transform::template::util::TransformTemplateCustomizerUtil.jclinit; }

    method jclinit() {
        return if $jci_TransformTemplateCustomizerUtil;
        $jci_TransformTemplateCustomizerUtil = True;
        $jsf_TransformTemplateCustomizerUtil__instance = JR.c('org::allbinary::logic::visual::transform::template::util::TransformTemplateCustomizerUtil').new.jinit_TransformTemplateCustomizerUtil_0();
    }
    method jsget_instance() is rw { $jci_TransformTemplateCustomizerUtil or org::allbinary::logic::visual::transform::template::util::TransformTemplateCustomizerUtil.jclinit; $jsf_TransformTemplateCustomizerUtil__instance }

    method initFields_TransformTemplateCustomizerUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_TransformTemplateCustomizerUtil or org::allbinary::logic::visual::transform::template::util::TransformTemplateCustomizerUtil.jclinit;
        return $jsf_TransformTemplateCustomizerUtil__instance;
    }
    method jinit_TransformTemplateCustomizerUtil_0() {
        self.jinit_Object_0();
        self.initFields_TransformTemplateCustomizerUtil();
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $SPACE = JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE;
        $!jf_CUSTOMIZER_NAME = (JR.s($SPACE) ~ JR.s(JR.c('org::allbinary::logic::visual::transform::info::CustomizerTransformInfoData').jsget_NAME));
        $!jf_BODY_VIEWNAMEKEY = (JR.s($SPACE) ~ JR.s(JR.c('org::allbinary::logic::visual::transform::template::customizer::bodies::BodyData').getInstance_0().jf_VIEWNAMEKEY));
        $!jf_TITLE_VIEWNAMEKEY = (JR.s($SPACE) ~ JR.s(JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData').getInstance_0().jf_VIEWNAMEKEY));
        $!jf_GLOBALS_NEW = (JR.s(JR.c('org::allbinary::globals::GLOBALS2').jsget_NEW) ~ JR.s($SPACE));
        $!jf_GLOBALS_INSERT = (JR.s($commonStrings.jf_INSERT) ~ JR.s($SPACE));
        $!jf_GLOBALS_DELETE = (JR.s($commonStrings.jf_DELETE) ~ JR.s($SPACE));
        $!jf_GLOBALS_EDIT = (JR.s(JR.c('org::allbinary::globals::GLOBALS2').jsget_EDIT) ~ JR.s($SPACE));
        $!jf_GLOBALS_UPDATE = (JR.s($commonStrings.jf_UPDATE) ~ JR.s($SPACE));
        self;
    }
    method getPageNameHack_2($viewName is copy, $storeName is copy) {
        my $SPACE = JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE;
        my $ONE_EMPTY_STRING_ARRAY = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_ONE_EMPTY_STRING_ARRAY;
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2([(JR.s($viewName) ~ JR.s($SPACE)),], $ONE_EMPTY_STRING_ARRAY);
        $hashMap.put_2([(JR.s($storeName) ~ JR.s($SPACE)),], $ONE_EMPTY_STRING_ARRAY);
        $hashMap.put_2([$!jf_CUSTOMIZER_NAME,], $ONE_EMPTY_STRING_ARRAY);
        $hashMap.put_2([$!jf_BODY_VIEWNAMEKEY,], $ONE_EMPTY_STRING_ARRAY);
        $hashMap.put_2([$!jf_TITLE_VIEWNAMEKEY,], $ONE_EMPTY_STRING_ARRAY);
        $hashMap.put_2([$!jf_GLOBALS_NEW,], $ONE_EMPTY_STRING_ARRAY);
        $hashMap.put_2([$!jf_GLOBALS_INSERT,], $ONE_EMPTY_STRING_ARRAY);
        $hashMap.put_2([$!jf_GLOBALS_DELETE,], $ONE_EMPTY_STRING_ARRAY);
        $hashMap.put_2([$!jf_GLOBALS_EDIT,], $ONE_EMPTY_STRING_ARRAY);
        $hashMap.put_2([$!jf_GLOBALS_UPDATE,], $ONE_EMPTY_STRING_ARRAY);
        my $replace = Any;
        my $rootViewName = $replace.all_1($viewName);
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('RootViewName for ObjectConfig: ') ~ JR.s($rootViewName)), self, 'getPageNameHack');
        }
        return $rootViewName;
    }
}


JR.register('org::allbinary::logic::visual::transform::template::util::TransformTemplateCustomizerUtil', org::allbinary::logic::visual::transform::template::util::TransformTemplateCustomizerUtil);

