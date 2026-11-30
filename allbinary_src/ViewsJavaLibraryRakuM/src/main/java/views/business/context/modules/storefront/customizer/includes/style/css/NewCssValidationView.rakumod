# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.style.css
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::customizer::includes::style::css::CssCustomizerView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_NewCssValidationView;

class views::business::context::modules::storefront::customizer::includes::style::css::NewCssValidationView is views::business::context::modules::storefront::customizer::includes::style::css::CssCustomizerView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_NewCssValidationView or views::business::context::modules::storefront::customizer::includes::style::css::NewCssValidationView.jclinit; }

    method jclinit() {
        return if $jci_NewCssValidationView;
        $jci_NewCssValidationView = True;
        views::business::context::modules::storefront::customizer::includes::style::css::CssCustomizerView.jclinit;
    }

    method initFields_NewCssValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_NewCssValidationView_1($transformInfoInterface is copy) {
        self.jinit_CssCustomizerView_1($transformInfoInterface);
        self.initFields_NewCssValidationView();
        self.jf_styleValidationInterface = JR.c('org::allbinary::logic::visual::transform::template::customizer::includes::style::css::GenericCssStyleValidation').new.jinit_GenericCssStyleValidation_0();
        self;
    }
    method toXmlDoc_0() {
        return Any;
    }
    method isValid_0() {
        {
            {;
                JR.c('views::business::context::modules::storefront::customizer::CustomizerUtil').getInstance_0().insert_2(self.getTransformInfoInterface_0(), self.jf_styleValidationInterface);
            }
            return True;
            CATCH { default {
                my $jcaughtN70600 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70600, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70600;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN70600);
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
                my $jcaughtN70918 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70918, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70918;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN70918);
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


JR.register('views::business::context::modules::storefront::customizer::includes::style::css::NewCssValidationView', views::business::context::modules::storefront::customizer::includes::style::css::NewCssValidationView);

