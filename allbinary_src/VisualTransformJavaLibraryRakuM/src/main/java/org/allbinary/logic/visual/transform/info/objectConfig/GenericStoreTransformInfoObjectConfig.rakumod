# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.objectConfig
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfig;
my $jci_GenericStoreTransformInfoObjectConfig;

class org::allbinary::logic::visual::transform::info::objectConfig::GenericStoreTransformInfoObjectConfig is org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfig {
    has $.jf_logUtil is rw = Any;
    has $.jf_abeClientInformation is rw = Any;

    submethod TWEAK() { $jci_GenericStoreTransformInfoObjectConfig or org::allbinary::logic::visual::transform::info::objectConfig::GenericStoreTransformInfoObjectConfig.jclinit; }

    method jclinit() {
        return if $jci_GenericStoreTransformInfoObjectConfig;
        $jci_GenericStoreTransformInfoObjectConfig = True;
        org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfig.jclinit;
    }

    method initFields_GenericStoreTransformInfoObjectConfig() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_GenericStoreTransformInfoObjectConfig_2($abeClientInformation is copy, $transformInfoInterface is copy) {
        self.jinit_TransformInfoObjectConfig_1($transformInfoInterface);
        self.initFields_GenericStoreTransformInfoObjectConfig();
        $!jf_abeClientInformation = $abeClientInformation;
        self;
    }
    method jinit_GenericStoreTransformInfoObjectConfig_3($abeClientInformation is copy, $transformInfoInterface is copy, $document is copy) {
        self.jinit_TransformInfoObjectConfig_2($transformInfoInterface, $document);
        self.initFields_GenericStoreTransformInfoObjectConfig();
        $!jf_abeClientInformation = $abeClientInformation;
        self.setDocument_1(self.generate_1(self.toXmlDoc_0()));
        self;
    }
    method jinit_GenericStoreTransformInfoObjectConfig_4($abeClientInformation is copy, $transformInfoInterface is copy, $name is copy, $type is copy) {
        self.jinit_TransformInfoObjectConfig_3($transformInfoInterface, $name, $type);
        self.initFields_GenericStoreTransformInfoObjectConfig();
        $!jf_abeClientInformation = $abeClientInformation;
        self.setDocument_1(self.generate_1(self.toXmlDoc_0()));
        self;
    }
    method generate_1($objectConfigDocument is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('TransformInfo: ');
            if (((self.getTransformInfoInterface_0()).defined)) {
                $stringBuffer.append_1(self.getTransformInfoInterface_0().getName_0());
            } else {
                $stringBuffer.append_1('No Owner!?#@');
            }
            $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'generate()');
        }
        my $transformInfoHttpStoreInterface = self.getTransformInfoInterface_0();
        my $objectConfigDocumentString = JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1($objectConfigDocument);
        my $replaceHashMap = self.createReplaceHashMap_2($transformInfoHttpStoreInterface, $objectConfigDocumentString);
        return self.generate_2($objectConfigDocumentString, $replaceHashMap);
    }
    method createReplaceHashMap_2($transformInfoHttpStoreInterface is copy, $objectConfigDocumentString is copy) {
        my $storeName = $transformInfoHttpStoreInterface.getStoreName_0();
        my $hashMap = self.createHashMap_2($transformInfoHttpStoreInterface, $objectConfigDocumentString);
        my $transformInfoObjectConfigData = JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData').getInstance_0();
        $hashMap.put_2((JR.s($transformInfoObjectConfigData.jf_VARKEY) ~ JR.s(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME)), $storeName);
        my $pageName = JR.c('org::allbinary::logic::visual::transform::template::util::TransformTemplateCustomizerUtil').getInstance_0().getPageNameHack_2(self.getTransformInfoInterface_0().getName_0(), $storeName);
        $hashMap.put_2((JR.s($transformInfoObjectConfigData.jf_VARKEY) ~ JR.s(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_PARTIAL)), $pageName);
        return $hashMap;
    }
    method createHashMap_2($transformInfoHttpStoreInterface is copy, $objectConfigDocumentString is copy) {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        my $storeName = $transformInfoHttpStoreInterface.getStoreName_0();
        my $propertiesHashMap = $transformInfoHttpStoreInterface.getPropertiesHashMap_0();
        my $templateNameOverride = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().getNonNull_1($propertiesHashMap.get_1(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_PARTIAL));
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('TemplateNameOverride: ') ~ JR.s($templateNameOverride)), self, 'generate()');
        }
        my $templateNameStringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $templateNameStringBuffer.append_1($storeName);
        $templateNameStringBuffer.append_1($templateNameOverride);
        $templateNameStringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
        $templateNameStringBuffer.append_1(JR.c('org::allbinary::logic::visual::transform::info::RootTransformInfoData').jsget_NAME);
        my $templateNameKey = (JR.s(JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData').getInstance_0().jf_VARKEY) ~ JR.s(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_OWNER));
        if (($objectConfigDocumentString.indexOf_1($templateNameKey) != JR.i32(-1))) {
            my $templateInterface = JR.c('org::allbinary::logic::visual::transform::template::TransformTemplateFactory').getInstance_0().getInstance_4($!jf_abeClientInformation, $templateNameStringBuffer.toString_0(), $transformInfoHttpStoreInterface.getPropertiesHashMap_0(), $transformInfoHttpStoreInterface.getPageContext_0());
            my $selectedTemplate = $templateInterface.getName_0();
            $hashMap.put_2($templateNameKey, $selectedTemplate);
        }
        return $hashMap;
    }
    method generate_2($objectConfigDocumentString is copy, $hashMap is copy) {
        my $replace = JR.c('org::allbinary::logic::string::regex::replace::Replace').new.jinit_Replace_1($hashMap);
        my $newObjectConfigDocument = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_1($replace.all_1($objectConfigDocumentString));
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('Final ObjectConfig: ') ~ JR.s(JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1($newObjectConfigDocument))), self, 'generate()');
        }
        return $newObjectConfigDocument;
    }
}


JR.register('org::allbinary::logic::visual::transform::info::objectConfig::GenericStoreTransformInfoObjectConfig', org::allbinary::logic::visual::transform::info::objectConfig::GenericStoreTransformInfoObjectConfig);

