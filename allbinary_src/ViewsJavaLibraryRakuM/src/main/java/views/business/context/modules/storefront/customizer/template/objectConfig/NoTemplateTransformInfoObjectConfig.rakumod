# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.template.objectConfig
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfig;
my $jci_NoTemplateTransformInfoObjectConfig;

class views::business::context::modules::storefront::customizer::template::objectConfig::NoTemplateTransformInfoObjectConfig is org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfig {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_NoTemplateTransformInfoObjectConfig or views::business::context::modules::storefront::customizer::template::objectConfig::NoTemplateTransformInfoObjectConfig.jclinit; }

    method jclinit() {
        return if $jci_NoTemplateTransformInfoObjectConfig;
        $jci_NoTemplateTransformInfoObjectConfig = True;
        org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfig.jclinit;
    }

    method initFields_NoTemplateTransformInfoObjectConfig() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_NoTemplateTransformInfoObjectConfig_1($transformInfoInterface is copy) {
        self.jinit_TransformInfoObjectConfig_1($transformInfoInterface);
        self.initFields_NoTemplateTransformInfoObjectConfig();
        self;
    }
    method jinit_NoTemplateTransformInfoObjectConfig_2($transformInfoInterface is copy, $document is copy) {
        self.jinit_TransformInfoObjectConfig_2($transformInfoInterface, $document);
        self.initFields_NoTemplateTransformInfoObjectConfig();
        self.setDocument_1(self.generate_1(self.toXmlDoc_0()));
        self;
    }
    method jinit_NoTemplateTransformInfoObjectConfig_3($transformInfoInterface is copy, $name is copy, $type is copy) {
        self.jinit_TransformInfoObjectConfig_3($transformInfoInterface, $name, $type);
        self.initFields_NoTemplateTransformInfoObjectConfig();
        self.setDocument_1(self.generate_1(self.toXmlDoc_0()));
        self;
    }
    method generate_1($objectConfigDocument is copy) {
        my $docString = JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1($objectConfigDocument);
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('Initial ObjectConfig: ') ~ JR.s($docString)), self, 'generate()');
        }
        my $storeName = self.getTransformInfoInterface_0().getStoreName_0();
        my $viewName = self.getTransformInfoInterface_0().getName_0();
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        my $VARKEY = JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData').getInstance_0().jf_VARKEY;
        $hashMap.put_2((JR.s($VARKEY) ~ JR.s(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME)), $storeName);
        $hashMap.put_2((JR.s($VARKEY) ~ JR.s(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_OWNER)), $viewName);
        my $pageName = JR.c('org::allbinary::logic::visual::transform::template::util::TransformTemplateCustomizerUtil').getInstance_0().getPageNameHack_2(self.getTransformInfoInterface_0().getName_0(), self.getTransformInfoInterface_0().getStoreName_0());
        $hashMap.put_2((JR.s($VARKEY) ~ JR.s(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_PARTIAL)), $pageName);
        my $replace = JR.c('org::allbinary::logic::string::regex::replace::Replace').new.jinit_Replace_1($hashMap);
        my $newObjectConfigDocument = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_1($replace.all_1($docString));
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('Final ObjectConfig: ') ~ JR.s(JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1($newObjectConfigDocument))), self, 'generate()');
        }
        return $newObjectConfigDocument;
    }
}


JR.register('views::business::context::modules::storefront::customizer::template::objectConfig::NoTemplateTransformInfoObjectConfig', views::business::context::modules::storefront::customizer::template::objectConfig::NoTemplateTransformInfoObjectConfig);

