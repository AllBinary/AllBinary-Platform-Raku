# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer
use v6.d;
need JR;
need java::lang::Object;
my $jci_CustomizerUtil;
my $jsf_CustomizerUtil__instance = Any;

class views::business::context::modules::storefront::customizer::CustomizerUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_CustomizerUtil or views::business::context::modules::storefront::customizer::CustomizerUtil.jclinit; }

    method jclinit() {
        return if $jci_CustomizerUtil;
        $jci_CustomizerUtil = True;
        $jsf_CustomizerUtil__instance = JR.c('views::business::context::modules::storefront::customizer::CustomizerUtil').new.jinit_CustomizerUtil_0();
    }
    method jsget_instance() is rw { $jci_CustomizerUtil or views::business::context::modules::storefront::customizer::CustomizerUtil.jclinit; $jsf_CustomizerUtil__instance }

    method initFields_CustomizerUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_CustomizerUtil or views::business::context::modules::storefront::customizer::CustomizerUtil.jclinit;
        return $jsf_CustomizerUtil__instance;
    }
    method jinit_CustomizerUtil_0() {
        self.jinit_Object_0();
        self.initFields_CustomizerUtil();
        self;
    }
    method getTransformInfoInterfaceToCustomize_2($customizerTransformInfoInterface is copy, $transformInfoInterface is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('View Name: ') ~ JR.s($customizerTransformInfoInterface.getName_0())), self, 'getTransformInfoInterfaceToCustomize()');
        }
        my $transformInfoEntityInterface = JR.c('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder').getInstance_0();
        my $viewName = $transformInfoInterface.getName_0();
        my $httpTransformInfoInterface = $customizerTransformInfoInterface;
        my $customizedTransformInfoInterface = $transformInfoEntityInterface.get_3($viewName, $httpTransformInfoInterface.getPropertiesHashMap_0(), $httpTransformInfoInterface.getPageContext_0());
        return $customizedTransformInfoInterface;
    }
    method getTransformInfoObjectConfigComponentNodesToCustomize_2($customizerTransformInfoInterface is copy, $transformInfoInterface is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('View Name: ') ~ JR.s($customizerTransformInfoInterface.getName_0())), self, 'getTransformInfoObjectConfigComponentNodesToCustomize()');
        }
        my $transformInfoEntityInterface = JR.c('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder').getInstance_0();
        my $viewName = $transformInfoInterface.getName_0();
        my $httpTransformInfoInterface = $customizerTransformInfoInterface;
        my $customizedTransformInfoInterface = $transformInfoEntityInterface.get_3($viewName, $httpTransformInfoInterface.getPropertiesHashMap_0(), $httpTransformInfoInterface.getPageContext_0());
        return self.getTransformInfoObjectConfigComponentNodes_1($customizedTransformInfoInterface);
    }
    method getTransformInfoObjectConfigComponentNodes_1($transformInfoInterface is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('View Name: ') ~ JR.s($transformInfoInterface.getName_0())), self, 'getTransformInfoObjectConfigComponentNodes()');
        }
        my $transformInfoObjectConfigInterface = $transformInfoInterface.getObjectConfigInterface_0();
        return $transformInfoObjectConfigInterface.getTransforms_0();
    }
    method getTransformInfoObjectConfigGroupComponentNodes_1($transformInfoInterface is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('View Name: ') ~ JR.s($transformInfoInterface.getName_0())), self, 'getTransformInfoObjectConfigComponentNodes()');
        }
        my $transformInfoObjectConfigInterface = $transformInfoInterface.getObjectConfigInterface_0();
        return $transformInfoObjectConfigInterface.getGroupTransforms_0();
    }
    method insert_2($transformInfoInterface is copy, $domNodeInterface is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('View Name: ') ~ JR.s($transformInfoInterface.getName_0())), self, 'insert()');
        }
        my $transformInfoEntityInterface = JR.c('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder').getInstance_0();
        my $allViewsToBeModified = self.getTransformInfoObjectConfigGroupComponentNodes_1($transformInfoInterface);
        my $document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_0();
        $document.appendChild_1($domNodeInterface.toXmlNode_1($document));
        my $documentString = JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1($document);
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $stringBuffer.append_1('Total Views For Modification: ');
            $stringBuffer.appendint_1($allViewsToBeModified.size_0());
            $stringBuffer.append_1(' New Xml/Data: ');
            $stringBuffer.append_1($documentString);
            $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'insert()');
        }
        $transformInfoInterface.setData_1($documentString);
        my $size = $allViewsToBeModified.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $transformInfo = $allViewsToBeModified.get_1($index);
            my $viewNameOfViewToBeModified = $transformInfo.getName_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $stringBuffer.delete_2(0, $stringBuffer.length_0());
                $stringBuffer.append_1($transformInfoInterface.getName_0());
                $stringBuffer.append_1(' is modifying view: ');
                $stringBuffer.append_1($viewNameOfViewToBeModified);
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'insert()');
            }
            my $httpTransformInfoInterface = $transformInfoInterface;
            my $specifiedTransformInfoInterface = $transformInfoEntityInterface.get_3($viewNameOfViewToBeModified, $httpTransformInfoInterface.getPropertiesHashMap_0(), $httpTransformInfoInterface.getPageContext_0());
            if ((!($specifiedTransformInfoInterface).defined)) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $stringBuffer.delete_2(0, $stringBuffer.length_0());
                    $stringBuffer.append_1($transformInfoInterface.getName_0());
                    $stringBuffer.append_1(' is unable to add data to view: ');
                    $stringBuffer.append_1($viewNameOfViewToBeModified);
                    $stringBuffer.append_1(' since it does not exist');
                    $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'insert()');
                }
            } else {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3((JR.s((JR.s($transformInfoInterface.getName_0()) ~ JR.s(' is adding data to view: '))) ~ JR.s($viewNameOfViewToBeModified)), self, 'insert()');
                }
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $stringBuffer.delete_2(0, $stringBuffer.length_0());
                    $stringBuffer.append_1($viewNameOfViewToBeModified);
                    $stringBuffer.append_1(' is changing data in ');
                    $stringBuffer.append_1($specifiedTransformInfoInterface.getDataFilePath_0().toString_0());
                    $stringBuffer.append_1(" to the following data:\n");
                    $stringBuffer.append_1($documentString);
                    $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'insert()');
                }
                self.write_2($specifiedTransformInfoInterface, $documentString);
            }
        }
        }
    }
    method write_2($specifiedTransformInfoInterface is copy, $documentString is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('View Name: ') ~ JR.s($specifiedTransformInfoInterface.getName_0())), self, 'write()');
        }
        my $transformInfoEntityInterface = JR.c('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder').getInstance_0();
        $specifiedTransformInfoInterface.setData_1($documentString);
        $transformInfoEntityInterface.update_1($specifiedTransformInfoInterface.toHashMap_0());
    }
    method getViewDataForComponentsInObjectConfig_1($transformInfoInterface is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('View Name: ') ~ JR.s($transformInfoInterface.getName_0())), self, 'getViewDataForComponentsInObjectConfig()');
        }
        my $transformInfoObjectConfigInterface = $transformInfoInterface.getObjectConfigInterface_0();
        my $allViewsToBeModified = $transformInfoObjectConfigInterface.getGroupTransforms_0();
        my $transformInfoEntityInterface = JR.c('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder').getInstance_0();
        my $size = $allViewsToBeModified.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $nextTransformInfoInterface = $allViewsToBeModified.get_1($index);
            my $viewNameOfViewToBeModified = $nextTransformInfoInterface.getName_0();
            my $httpTransformInfoInterface = $transformInfoInterface;
            my $specifiedTransformInfoInterface = $transformInfoEntityInterface.get_3($viewNameOfViewToBeModified, $httpTransformInfoInterface.getPropertiesHashMap_0(), $httpTransformInfoInterface.getPageContext_0());
            return $specifiedTransformInfoInterface.getDataDocument_0();
        }
        }
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Components Specified in ObjectConfig'));
    }
}


JR.register('views::business::context::modules::storefront::customizer::CustomizerUtil', views::business::context::modules::storefront::customizer::CustomizerUtil);

