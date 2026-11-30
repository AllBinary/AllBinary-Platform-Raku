# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransformInfoPropertiesFactory;
my $jsf_TransformInfoPropertiesFactory__instance = Any;

class org::allbinary::logic::visual::transform::info::TransformInfoPropertiesFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_TransformInfoPropertiesFactory or org::allbinary::logic::visual::transform::info::TransformInfoPropertiesFactory.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoPropertiesFactory;
        $jci_TransformInfoPropertiesFactory = True;
        $jsf_TransformInfoPropertiesFactory__instance = JR.c('org::allbinary::logic::visual::transform::info::TransformInfoPropertiesFactory').new.jinit_TransformInfoPropertiesFactory_0();
    }
    method jsget_instance() is rw { $jci_TransformInfoPropertiesFactory or org::allbinary::logic::visual::transform::info::TransformInfoPropertiesFactory.jclinit; $jsf_TransformInfoPropertiesFactory__instance }

    method initFields_TransformInfoPropertiesFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_TransformInfoPropertiesFactory or org::allbinary::logic::visual::transform::info::TransformInfoPropertiesFactory.jclinit;
        return $jsf_TransformInfoPropertiesFactory__instance;
    }
    method jinit_TransformInfoPropertiesFactory_0() {
        self.jinit_Object_0();
        self.initFields_TransformInfoPropertiesFactory();
        self;
    }
    method getInstance_1($node is copy) {
        my $transformInfoChildNodeList = $node.getChildNodes_0();
        my $transformInfoData = JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0();
        my $attributes = $node.getAttributes_0();
        my $attrNode = $attributes.getNamedItem_1($transformInfoData.jf_NAME);
        my $name = $attrNode.getValue_0();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s((JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_NEXT) ~ JR.s(' View Name: '))) ~ JR.s($name)), self, 'toTransformInfoPropertiesHashMap()');
        }
        my $labelNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNodeNoThrow_2($transformInfoData.jf_LABEL, $transformInfoChildNodeList);
        my $label = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodesValue_1($labelNode);
        if ((!($label).defined)) {
            $label = $name;
        }
        my $descriptionNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2($transformInfoData.jf_DESCRIPTION, $transformInfoChildNodeList);
        my $description = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodesValue_1($descriptionNode);
        my $objectFileNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2($transformInfoData.jf_OBJECTFILENAME, $transformInfoChildNodeList);
        my $objectFileName = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($objectFileNode);
        my $objectConfigFileNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2($transformInfoData.jf_OBJECTCONFIGFILENAME, $transformInfoChildNodeList);
        my $objectConfigFileName = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($objectConfigFileNode);
        my $templateFileNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2($transformInfoData.jf_TEMPLATEFILENAME, $transformInfoChildNodeList);
        my $templateFileName = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($templateFileNode);
        my $transformInfoProperties = JR.c('org::allbinary::logic::visual::transform::info::TransformInfoProperties').new.jinit_TransformInfoProperties_6($name, $label, $description, $objectFileName, $objectConfigFileName, $templateFileName);
        return $transformInfoProperties;
    }
}


JR.register('org::allbinary::logic::visual::transform::info::TransformInfoPropertiesFactory', org::allbinary::logic::visual::transform::info::TransformInfoPropertiesFactory);

