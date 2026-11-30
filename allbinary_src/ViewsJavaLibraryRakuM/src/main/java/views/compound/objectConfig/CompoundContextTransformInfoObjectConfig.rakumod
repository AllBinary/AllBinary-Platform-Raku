# Generated Code Do Not Modify
# package views.compound.objectConfig
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::info::objectConfig::GenericStoreTransformInfoObjectConfig;
my $jci_CompoundContextTransformInfoObjectConfig;

class views::compound::objectConfig::CompoundContextTransformInfoObjectConfig is org::allbinary::logic::visual::transform::info::objectConfig::GenericStoreTransformInfoObjectConfig {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_CompoundContextTransformInfoObjectConfig or views::compound::objectConfig::CompoundContextTransformInfoObjectConfig.jclinit; }

    method jclinit() {
        return if $jci_CompoundContextTransformInfoObjectConfig;
        $jci_CompoundContextTransformInfoObjectConfig = True;
        org::allbinary::logic::visual::transform::info::objectConfig::GenericStoreTransformInfoObjectConfig.jclinit;
    }

    method initFields_CompoundContextTransformInfoObjectConfig() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_CompoundContextTransformInfoObjectConfig_2($abeClientInformation is copy, $transformInfoInterface is copy) {
        self.jinit_GenericStoreTransformInfoObjectConfig_2($abeClientInformation, $transformInfoInterface);
        self.initFields_CompoundContextTransformInfoObjectConfig();
        self;
    }
    method jinit_CompoundContextTransformInfoObjectConfig_3($abeClientInformation is copy, $transformInfoInterface is copy, $document is copy) {
        self.jinit_GenericStoreTransformInfoObjectConfig_3($abeClientInformation, $transformInfoInterface, $document);
        self.initFields_CompoundContextTransformInfoObjectConfig();
        self.setDocument_1(self.generate_1(self.toXmlDoc_0()));
        self;
    }
    method jinit_CompoundContextTransformInfoObjectConfig_4($abeClientInformation is copy, $transformInfoInterface is copy, $name is copy, $type is copy) {
        self.jinit_GenericStoreTransformInfoObjectConfig_4($abeClientInformation, $transformInfoInterface, $name, $type);
        self.initFields_CompoundContextTransformInfoObjectConfig();
        self.setDocument_1(self.generate_1(self.toXmlDoc_0()));
        self;
    }
    method get_0() {
        my $storeName = self.getTransformInfoInterface_0().getStoreName_0();
        my $httpTransformInfoInterface = self.getTransformInfoInterface_0();
        my $templateNameOverride = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().getNonNull_1($httpTransformInfoInterface.getPropertiesHashMap_0().get_1(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_PARTIAL));
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($storeName);
        $stringBuffer.append_1($templateNameOverride);
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
        $stringBuffer.append_1(JR.c('org::allbinary::logic::visual::transform::info::RootTransformInfoData').jsget_NAME);
        my $rootComponentInterface = JR.c('org::allbinary::logic::visual::transform::TransformFactory').getInstance_0().getInstance_3(self.jf_abeClientInformation, $stringBuffer.toString_0(), self.getTransformInfoInterface_0());
        my $viewVector = self.getTransformDomNodes_0();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('Root View Called with: ') ~ JR.str($viewVector.size_0())), self, 'get(transformInfoInterface)');
        }
        my $rootView = $rootComponentInterface.view_0();
        my $startXMLHeader = "<xsl:text disable-output-escaping=\"yes\" ><![CDATA[";
        my $endXMLHeader = ']]></xsl:text>';
        my $size = $viewVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $objectConfigTransformInfoDomNode = $viewVector.get_1($index);
            my $templateKey = $objectConfigTransformInfoDomNode.getReplaceKey_0();
            my $componentInterface = JR.c('org::allbinary::logic::visual::transform::TransformFactory').getInstance_0().getInstance_3(self.jf_abeClientInformation, $objectConfigTransformInfoDomNode.getTransformInfoInterface_0().getName_0(), self.getTransformInfoInterface_0());
            my $replacementViewString = $componentInterface.view_0();
            $replacementViewString = JR.c('org::allbinary::data::tree::dom::document::DocumentToNode').convertDocumentToNodeString_1($replacementViewString);
            $stringBuffer.delete_2(0, $stringBuffer.length_0());
            $stringBuffer.append_1($startXMLHeader);
            $stringBuffer.append_1($replacementViewString);
            $stringBuffer.append_1($endXMLHeader);
            my $templateValue = $stringBuffer.toString_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $stringBuffer.delete_2(0, $stringBuffer.length_0());
                $stringBuffer.append_1('Replacing: ');
                $stringBuffer.append_1($templateKey);
                $stringBuffer.append_1(' with ');
                $stringBuffer.append_1($templateValue);
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'get()');
            }
            my $replace = JR.c('org::allbinary::logic::string::regex::replace::Replace').new.jinit_Replace_2($templateKey, $templateValue);
            $rootView = $replace.all_1($rootView);
        }
        }
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('End: Result of a compound view: ') ~ JR.s($rootView)), self, 'get()');
        }
        return $rootView;
    }
    method createInputStream_0() {
        my $completeTemplateViewBytes = self.get_0().getBytes_0();
        my $bais = JR.c('java::io::ByteArrayInputStream').new.jinit_ByteArrayInputStream_1($completeTemplateViewBytes);
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('Template: ') ~ JR.s(JR.newString($completeTemplateViewBytes).toString_0())), self, 'createInputStream()');
        }
        return $bais;
    }
}


JR.register('views::compound::objectConfig::CompoundContextTransformInfoObjectConfig', views::compound::objectConfig::CompoundContextTransformInfoObjectConfig);

