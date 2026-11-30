# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.template
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_InsertCustomizerValidationView;

class views::business::context::modules::storefront::customizer::template::InsertCustomizerValidationView is views::business::context::modules::storefront::HttpStoreComponentView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_viewName is rw = Any;

    submethod TWEAK() { $jci_InsertCustomizerValidationView or views::business::context::modules::storefront::customizer::template::InsertCustomizerValidationView.jclinit; }

    method jclinit() {
        return if $jci_InsertCustomizerValidationView;
        $jci_InsertCustomizerValidationView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_InsertCustomizerValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_InsertCustomizerValidationView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_InsertCustomizerValidationView();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('View Name: ') ~ JR.s($transformInfoInterface.getName_0())), self, self.jf_commonStrings.jf_CONSTRUCTOR);
        }
        my $requestHashMap = JR.c('org::allbinary::logic::communication::http::request::RequestParams').new.jinit_RequestParams_1(self.getPageContext_0()).toHashMap_0();
        $!jf_viewName = $requestHashMap.get_1(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_NAME);
        self;
    }
    method isValid_0() {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3('Started Validation', self, self.jf_commonStrings.jf_IS_VALID);
            }
            my $isValid = True;
            if (JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($!jf_viewName)) {
                $isValid = False;
            } else {
                my $objectConfig = JR.c('views::business::context::modules::storefront::customizer::template::objectConfig::NoTemplateTransformInfoObjectConfig').new.jinit_NoTemplateTransformInfoObjectConfig_2(self.getTransformInfoInterface_0(), self.getTransformInfoInterface_0().getObjectConfigInterface_0().toXmlDoc_0());
                my $componentVector = $objectConfig.getGroupTransforms_0();
                my $size = $componentVector.size_0();
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                    $stringBuffer.append_1('Pointing ');
                    $stringBuffer.appendint_1($componentVector.size_0());
                    $stringBuffer.append_1(' Components');
                    $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, self.jf_commonStrings.jf_IS_VALID);
                }
                {
                    my $index = 0;
                    loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                    my $transformInfo = $componentVector.get_1($index);
                    my $transformInfoName = $transformInfo.getName_0();
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                        $!jf_logUtil.putF_3((JR.s('Setting Template Component with ViewName: ') ~ JR.s($transformInfoName)), self, self.jf_commonStrings.jf_IS_VALID);
                    }
                    my $componentInterface = JR.c('org::allbinary::logic::visual::transform::TransformFactory').getInstance_0().getInstance_3(self.jf_abeClientInformation, $transformInfoName, self.getTransformInfoInterface_0());
                    my $templateViewObjectConfig = JR.c('views::business::context::modules::storefront::customizer::template::objectConfig::InsertTemplateCustomizerTransformInfoObjectConfig').new.jinit_InsertTemplateCustomizerTransformInfoObjectConfig_2($componentInterface.getTransformInfoInterface_0(), $componentInterface.getTransformInfoInterface_0().getObjectConfigInterface_0().toXmlDoc_0());
                    my $storeName = self.getTransformInfoInterface_0().getStoreName_0();
                    my $endIndex = JR.i32($!jf_viewName.indexOf_1($storeName) + $storeName.length_0());
                    my $storePrepend = $!jf_viewName.substring_2(0, $endIndex);
                    my $viewNamePostfix = $!jf_viewName.substring_2($endIndex, $!jf_viewName.length_0());
                    my $newViewNameStringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                    $newViewNameStringBuffer.append_1($storePrepend);
                    my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
                    my $transformInfosData = JR.c('org::allbinary::logic::visual::transform::info::TransformInfosData').getInstance_0();
                    if (($transformInfoName.indexOf_1($transformInfosData.jf_SMALL_PREVIEW) >= 0)) {
                        $newViewNameStringBuffer.append_1($commonSeps.jf_SPACE);
                        $newViewNameStringBuffer.append_1($transformInfosData.jf_SMALL_PREVIEW);
                    } elsif (($transformInfoName.indexOf_1($transformInfosData.jf_PREVIEW) >= 0)) {
                        $newViewNameStringBuffer.append_1($commonSeps.jf_SPACE);
                        $newViewNameStringBuffer.append_1($transformInfosData.jf_PREVIEW);
                    }
                    $newViewNameStringBuffer.append_1($commonSeps.jf_SPACE);
                    $newViewNameStringBuffer.append_1($viewNamePostfix);
                    if (($transformInfoName.indexOf_1(JR.c('org::allbinary::logic::visual::transform::info::GeneratorTransformInfoData').jsget_NAME) >= 0)) {
                        $newViewNameStringBuffer.append_1($commonSeps.jf_SPACE);
                        $newViewNameStringBuffer.append_1(JR.c('org::allbinary::logic::visual::transform::info::GeneratorTransformInfoData').jsget_NAME);
                    }
                    my $newViewName = $newViewNameStringBuffer.toString_0();
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                        $stringBuffer.append_1('Template Component: ');
                        $stringBuffer.append_1($transformInfoName);
                        $stringBuffer.append_1("\n Now Pointing To View Name: ");
                        $stringBuffer.append_1($newViewName);
                        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, self.jf_commonStrings.jf_IS_VALID);
                    }
                    $templateViewObjectConfig.set_1($newViewName);
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                        $stringBuffer.append_1('Template Component: ');
                        $stringBuffer.append_1($transformInfoName);
                        $stringBuffer.append_1("\n with ObjectConfig: ");
                        $stringBuffer.append_1($templateViewObjectConfig.toString_0());
                        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, self.jf_commonStrings.jf_IS_VALID);
                    }
                    $componentInterface.getTransformInfoInterface_0().setObjectConfigInterface_1($templateViewObjectConfig);
                    my $updatedTransformInfoHashMap = $componentInterface.getTransformInfoInterface_0().toHashMap_0();
                    JR.c('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder').getInstance_0().update_1($updatedTransformInfoHashMap);
                }
                }
            }
            return $isValid;
            CATCH { default {
                my $jcaughtN73014 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73014, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73014;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN73014);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Error: Template Name Is Empty.');
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN76078 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76078, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76078;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN76078);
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
    method view_0() {
        return JR.c('views::ValidationOnlyTempUtil').getInstance_0().view_1(self);
    }
    method getTransformInfoInterface_0() {
        return self.views::business::context::modules::storefront::HttpStoreComponentView::getTransformInfoInterface_0();
    }
}


JR.register('views::business::context::modules::storefront::customizer::template::InsertCustomizerValidationView', views::business::context::modules::storefront::customizer::template::InsertCustomizerValidationView);

