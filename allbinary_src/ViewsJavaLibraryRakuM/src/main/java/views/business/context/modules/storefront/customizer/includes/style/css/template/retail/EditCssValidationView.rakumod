# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.style.css.template.retail
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::customizer::includes::style::css::CssCustomizerView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_EditCssValidationView;

class views::business::context::modules::storefront::customizer::includes::style::css::template::retail::EditCssValidationView is views::business::context::modules::storefront::customizer::includes::style::css::CssCustomizerView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_EditCssValidationView or views::business::context::modules::storefront::customizer::includes::style::css::template::retail::EditCssValidationView.jclinit; }

    method jclinit() {
        return if $jci_EditCssValidationView;
        $jci_EditCssValidationView = True;
        views::business::context::modules::storefront::customizer::includes::style::css::CssCustomizerView.jclinit;
    }

    method initFields_EditCssValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_EditCssValidationView_1($transformInfoInterface is copy) {
        self.jinit_CssCustomizerView_1($transformInfoInterface);
        self.initFields_EditCssValidationView();
        self;
    }
    method isValid_0() {
        {
            my $document = JR.c('views::business::context::modules::storefront::customizer::CustomizerUtil').getInstance_0().getViewDataForComponentsInObjectConfig_1(self.getTransformInfoInterface_0());
            self.jf_styleValidationInterface = JR.c('org::allbinary::logic::visual::transform::template::customizer::includes::style::css::template::retail::EditCssStyleValidation').new.jinit_EditCssStyleValidation_1($document);
            my $isValid = self.jf_styleValidationInterface.isValid_0();
            return $isValid;
            CATCH { default {
                my $jcaughtN70546 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70546, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70546;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN70546);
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
                my $jcaughtN70926 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70926, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70926;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN70926);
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
        return self.views::business::context::modules::storefront::customizer::includes::style::css::CssCustomizerView::getTransformInfoInterface_0();
    }
}


JR.register('views::business::context::modules::storefront::customizer::includes::style::css::template::retail::EditCssValidationView', views::business::context::modules::storefront::customizer::includes::style::css::template::retail::EditCssValidationView);

