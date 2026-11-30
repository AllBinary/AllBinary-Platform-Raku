# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.style.theme
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::customizer::includes::style::theme::ThemeCustomizerView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_InsertThemeValidationView;

class views::business::context::modules::storefront::customizer::includes::style::theme::InsertThemeValidationView is views::business::context::modules::storefront::customizer::includes::style::theme::ThemeCustomizerView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_requestHashMap is rw = Any;

    submethod TWEAK() { $jci_InsertThemeValidationView or views::business::context::modules::storefront::customizer::includes::style::theme::InsertThemeValidationView.jclinit; }

    method jclinit() {
        return if $jci_InsertThemeValidationView;
        $jci_InsertThemeValidationView = True;
        views::business::context::modules::storefront::customizer::includes::style::theme::ThemeCustomizerView.jclinit;
    }

    method initFields_InsertThemeValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_InsertThemeValidationView_1($transformInfoInterface is copy) {
        self.jinit_ThemeCustomizerView_1($transformInfoInterface);
        self.initFields_InsertThemeValidationView();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_CONSTRUCTOR, self, 'started');
        }
        $!jf_requestHashMap = JR.c('org::allbinary::logic::communication::http::request::NameSpaceRequestParams').new.jinit_NameSpaceRequestParams_1(self.getPageContext_0()).toHashMap_0();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_CONSTRUCTOR, self, 'begin loading theme');
        }
        self;
    }
    method toXmlDoc_0() {
        return Any;
    }
    method isValid_0() {
        {
            my $isValid = True;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3('Started Validation', self, self.jf_commonStrings.jf_IS_VALID);
            }
            my $themeValidation = JR.c('org::allbinary::logic::visual::theme::ThemeValidation').new.jinit_ThemeValidation_2(self.getTransformInfoInterface_0(), $!jf_requestHashMap);
            if ((JR.same($themeValidation.isValid_0(), False))) {
                $isValid = False;
            }
            self.jf_validationInterface = $themeValidation.getCssStyleValidation_0();
            $isValid = self.jf_validationInterface.isValid_0();
            if ((JR.same($isValid, True))) {
                JR.c('views::business::context::modules::storefront::customizer::CustomizerUtil').getInstance_0().insert_2(self.getTransformInfoInterface_0(), self.jf_validationInterface);
            }
            return $isValid;
            CATCH { default {
                my $jcaughtN71374 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71374, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71374;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN71374);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN72083 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72083, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72083;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN72083);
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
        {
            return JR.c('views::business::context::modules::storefront::customizer::StoreCustomizerComponentUtil').getInstance_0().generate_2(self.jf_abeClientInformation, self.getTransformInfoInterface_0());
            CATCH { default {
                my $jcaughtN72427 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72427, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72427;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN72427);
                }
            } }
        }
    }
    method getTransformInfoInterface_0() {
        return self.views::business::context::modules::storefront::customizer::includes::style::theme::ThemeCustomizerView::getTransformInfoInterface_0();
    }
}


JR.register('views::business::context::modules::storefront::customizer::includes::style::theme::InsertThemeValidationView', views::business::context::modules::storefront::customizer::includes::style::theme::InsertThemeValidationView);

