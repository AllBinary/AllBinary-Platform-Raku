# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.generic.page
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::customizer::generic::page::PageView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_PageValidationView;

class views::business::context::modules::storefront::customizer::generic::page::PageValidationView is views::business::context::modules::storefront::customizer::generic::page::PageView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_PageValidationView or views::business::context::modules::storefront::customizer::generic::page::PageValidationView.jclinit; }

    method jclinit() {
        return if $jci_PageValidationView;
        $jci_PageValidationView = True;
        views::business::context::modules::storefront::customizer::generic::page::PageView.jclinit;
    }

    method initFields_PageValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_PageValidationView_1($transformInfoInterface is copy) {
        self.jinit_PageView_1($transformInfoInterface);
        self.initFields_PageValidationView();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('View Name: ') ~ JR.s($transformInfoInterface.getName_0())), self, 'PageViewValidation()');
        }
        self;
    }
    method isValid_0() {
        {
            my $isValid = True;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_IS_VALID);
            }
            my $transformInfoEntityInterface = JR.c('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder').getInstance_0();
            my $pageObjectConfigInterface = self.getTransformInfoInterface_0().getObjectConfigInterface_0();
            my $allViewsToBeModifiedVector = $pageObjectConfigInterface.getGroupTransforms_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('Views To Be Modified: ') ~ JR.str($allViewsToBeModifiedVector.size_0())), self, 'get(transformInfoInterface)');
            }
            my $size = $allViewsToBeModifiedVector.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $transformInfoInterface = $allViewsToBeModifiedVector.get_1($index);
                my $viewNameOfViewToBeModified = $transformInfoInterface.getName_0();
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                    $stringBuffer.append_1(self.getTransformInfoInterface_0().getName_0());
                    $stringBuffer.append_1(' is modifying view: ');
                    $stringBuffer.append_1($viewNameOfViewToBeModified);
                    $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'insert()');
                }
                my $httpTransformInfoInterface = self.getTransformInfoInterface_0();
                my $specifiedTransformInfoInterface = $transformInfoEntityInterface.get_3($viewNameOfViewToBeModified, $httpTransformInfoInterface.getPropertiesHashMap_0(), $httpTransformInfoInterface.getPageContext_0());
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                    $stringBuffer.append_1(self.getTransformInfoInterface_0().getName_0());
                    $stringBuffer.append_1(' is adding data to view: ');
                    $stringBuffer.append_1($viewNameOfViewToBeModified);
                    $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'insert()');
                }
                my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
                my $title = $specifiedTransformInfoInterface.getName_0().substring_1(self.getTransformInfoInterface_0().getStoreName_0().length_0());
                if (($title.compareTo_1('index') == 0)) {
                    $hashMap.put_2(JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData').getInstance_0().jf_TEXT, (JR.s(self.getTransformInfoInterface_0().getStoreName_0()) ~ JR.s(' - Home Page')));
                } else {
                    $hashMap.put_2(JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData').getInstance_0().jf_TEXT, (JR.s((JR.s(self.getTransformInfoInterface_0().getStoreName_0()) ~ JR.s(' -'))) ~ JR.s($title)));
                }
                my $pageValidation = JR.c('org::allbinary::logic::visual::transform::template::customizer::page::PageValidation').new.jinit_PageValidation_1($hashMap);
                if ((JR.same($pageValidation.isValid_0(), False))) {
                    $isValid = False;
                }
                if ((JR.same($isValid, True))) {
                    my $document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_0();
                    $document.appendChild_1($pageValidation.toXmlNode_1($document));
                    my $documentString = JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1($document);
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                        $stringBuffer.append_1($viewNameOfViewToBeModified);
                        $stringBuffer.append_1(' is changing data in ');
                        $stringBuffer.append_1($specifiedTransformInfoInterface.getDataFilePath_0().toString_0());
                        $stringBuffer.append_1(" to the following data:\n");
                        $stringBuffer.append_1($documentString);
                        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, self.jf_commonStrings.jf_IS_VALID);
                    }
                    JR.c('views::business::context::modules::storefront::customizer::CustomizerUtil').getInstance_0().write_2($specifiedTransformInfoInterface, $documentString);
                }
            }
            }
            return $isValid;
            CATCH { default {
                my $jcaughtN75274 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75274, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75274;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN75274);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            my $transformInfoEntityInterface = JR.c('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder').getInstance_0();
            my $objectConfig = self.getTransformInfoInterface_0().getObjectConfigInterface_0();
            my $httpTransformInfoInterface = self.getTransformInfoInterface_0();
            my $allViewsToBeModifiedVector = $objectConfig.getGroupTransforms_0();
            my $size = $allViewsToBeModifiedVector.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $transformInfoInterface = $allViewsToBeModifiedVector.get_1($index);
                my $viewNameOfViewToBeModified = $transformInfoInterface.getName_0();
                my $specifiedTransformInfoInterface = $transformInfoEntityInterface.get_3($viewNameOfViewToBeModified, $httpTransformInfoInterface.getPropertiesHashMap_0(), $httpTransformInfoInterface.getPageContext_0());
                my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
                my $title = $specifiedTransformInfoInterface.getName_0().substring_1(self.getTransformInfoInterface_0().getStoreName_0().length_0());
                if (($title.compareTo_1('index') == 0)) {
                    $hashMap.put_2(JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData').getInstance_0().jf_TEXT, (JR.s(self.getTransformInfoInterface_0().getStoreName_0()) ~ JR.s(' - Home Page')));
                } else {
                    $hashMap.put_2(JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData').getInstance_0().jf_TEXT, (JR.s((JR.s(self.getTransformInfoInterface_0().getStoreName_0()) ~ JR.s(' -'))) ~ JR.s($title)));
                }
                my $pageValidation = JR.c('org::allbinary::logic::visual::transform::template::customizer::page::PageValidation').new.jinit_PageValidation_1($hashMap);
                if ((JR.same($pageValidation.isValid_0(), False))) {
                    $stringBuffer.append_1((JR.s('TransformInfo Name for PageValidation:') ~ JR.s($specifiedTransformInfoInterface.getName_0())));
                    $stringBuffer.append_1((JR.s('PageValidation:') ~ JR.str($hashMap)));
                    $stringBuffer.append_1((JR.s('PageValidation Info:') ~ JR.str($pageValidation.validationInfo_0())));
                }
            }
            }
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN77847 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77847, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77847;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'An auto generated page name was invalid.';
                } else {
                    JR.throw($jcaughtN77847);
                }
            } }
        }
    }
    method toValidationInfoDoc_0() {
        return Any;
    }
    method toValidationInfoNode_1($document is copy) {
        return Any;
    }
    method getTransformInfoInterface_0() {
        return self.views::business::context::modules::storefront::customizer::generic::page::PageView::getTransformInfoInterface_0();
    }
}


JR.register('views::business::context::modules::storefront::customizer::generic::page::PageValidationView', views::business::context::modules::storefront::customizer::generic::page::PageValidationView);

