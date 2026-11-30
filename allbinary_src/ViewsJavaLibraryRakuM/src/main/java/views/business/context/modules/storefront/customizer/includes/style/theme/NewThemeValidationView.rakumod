# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.style.theme
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::customizer::includes::style::css::CssCustomizerView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_NewThemeValidationView;

class views::business::context::modules::storefront::customizer::includes::style::theme::NewThemeValidationView is views::business::context::modules::storefront::customizer::includes::style::css::CssCustomizerView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_NewThemeValidationView or views::business::context::modules::storefront::customizer::includes::style::theme::NewThemeValidationView.jclinit; }

    method jclinit() {
        return if $jci_NewThemeValidationView;
        $jci_NewThemeValidationView = True;
        views::business::context::modules::storefront::customizer::includes::style::css::CssCustomizerView.jclinit;
    }

    method initFields_NewThemeValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_NewThemeValidationView_1($transformInfoInterface is copy) {
        self.jinit_CssCustomizerView_1($transformInfoInterface);
        self.initFields_NewThemeValidationView();
        self.jf_styleValidationInterface = JR.c('org::allbinary::logic::visual::transform::template::customizer::includes::style::css::template::retail::CssStyleValidation').new.jinit_CssStyleValidation_0();
        self;
    }
    method toXmlDoc_0() {
        return Any;
    }
    method isValid_0() {
        {
            JR.c('views::business::context::modules::storefront::customizer::CustomizerUtil').getInstance_0().insert_2(self.getTransformInfoInterface_0(), self.jf_styleValidationInterface);
            return True;
            CATCH { default {
                my $jcaughtN70664 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70664, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70664;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN70664);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1(self.jf_styleValidationInterface.validationInfo_0());
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN70971 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70971, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70971;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN70971);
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
        return self.views::business::context::modules::storefront::customizer::includes::style::css::CssCustomizerView::getTransformInfoInterface_0();
    }
}


JR.register('views::business::context::modules::storefront::customizer::includes::style::theme::NewThemeValidationView', views::business::context::modules::storefront::customizer::includes::style::theme::NewThemeValidationView);

