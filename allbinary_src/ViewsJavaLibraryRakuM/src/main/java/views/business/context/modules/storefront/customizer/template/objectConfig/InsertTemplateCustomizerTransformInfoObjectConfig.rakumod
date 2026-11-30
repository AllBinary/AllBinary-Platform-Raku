# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.template.objectConfig
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::customizer::template::objectConfig::NoTemplateTransformInfoObjectConfig;
my $jci_InsertTemplateCustomizerTransformInfoObjectConfig;

class views::business::context::modules::storefront::customizer::template::objectConfig::InsertTemplateCustomizerTransformInfoObjectConfig is views::business::context::modules::storefront::customizer::template::objectConfig::NoTemplateTransformInfoObjectConfig {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_InsertTemplateCustomizerTransformInfoObjectConfig or views::business::context::modules::storefront::customizer::template::objectConfig::InsertTemplateCustomizerTransformInfoObjectConfig.jclinit; }

    method jclinit() {
        return if $jci_InsertTemplateCustomizerTransformInfoObjectConfig;
        $jci_InsertTemplateCustomizerTransformInfoObjectConfig = True;
        views::business::context::modules::storefront::customizer::template::objectConfig::NoTemplateTransformInfoObjectConfig.jclinit;
    }

    method initFields_InsertTemplateCustomizerTransformInfoObjectConfig() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_InsertTemplateCustomizerTransformInfoObjectConfig_1($transformInfoInterface is copy) {
        self.jinit_NoTemplateTransformInfoObjectConfig_1($transformInfoInterface);
        self.initFields_InsertTemplateCustomizerTransformInfoObjectConfig();
        self;
    }
    method jinit_InsertTemplateCustomizerTransformInfoObjectConfig_2($transformInfoInterface is copy, $document is copy) {
        self.jinit_NoTemplateTransformInfoObjectConfig_2($transformInfoInterface, $document);
        self.initFields_InsertTemplateCustomizerTransformInfoObjectConfig();
        self.setDocument_1(self.generate_1(self.toXmlDoc_0()));
        self;
    }
    method jinit_InsertTemplateCustomizerTransformInfoObjectConfig_3($transformInfoInterface is copy, $name is copy, $type is copy) {
        self.jinit_NoTemplateTransformInfoObjectConfig_3($transformInfoInterface, $name, $type);
        self.initFields_InsertTemplateCustomizerTransformInfoObjectConfig();
        self.setDocument_1(self.generate_1(self.toXmlDoc_0()));
        self;
    }
    method set_1($aParentViewName is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('Setting: ') ~ JR.s($aParentViewName)), self, 'set()');
        }
        my $document = self.toXmlDoc_0();
        my $parentComponentsNodeList = $document.getElementsByTagName_1(JR.c('org::allbinary::logic::visual::transform::info::TransformInfosData').getInstance_0().jf_NAME);
        if (((($parentComponentsNodeList).defined) && ($parentComponentsNodeList.getLength_0() > 0))) {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3('Replacing', self, 'set()');
            }
            my $componentNode = $parentComponentsNodeList.item_1(0).getChildNodes_0().item_1(0);
            if ((($componentNode).defined)) {
                $document.removeChild_1($componentNode);
            }
            $parentComponentsNodeList.item_1(0).appendChild_1(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoDomNodeView').new.jinit_TransformInfoDomNodeView_1($aParentViewName).toXmlNode_1($document));
        } else {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3('Setting', self, 'set()');
            }
            my $objectConfigNode = $document.getElementsByTagName_1(JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData').getInstance_0().jf_NAME).item_1(0);
            my $parentComponentsNode = $document.createElement_1(JR.c('org::allbinary::logic::visual::transform::info::TransformInfosData').getInstance_0().jf_NAME);
            $objectConfigNode.appendChild_1($parentComponentsNode);
            my $transformInfoDomNodeView = JR.c('org::allbinary::logic::visual::transform::info::TransformInfoDomNodeView').new.jinit_TransformInfoDomNodeView_1($aParentViewName);
            $parentComponentsNode.appendChild_1($transformInfoDomNodeView.toXmlNode_1($document));
        }
    }
}


JR.register('views::business::context::modules::storefront::customizer::template::objectConfig::InsertTemplateCustomizerTransformInfoObjectConfig', views::business::context::modules::storefront::customizer::template::objectConfig::InsertTemplateCustomizerTransformInfoObjectConfig);

