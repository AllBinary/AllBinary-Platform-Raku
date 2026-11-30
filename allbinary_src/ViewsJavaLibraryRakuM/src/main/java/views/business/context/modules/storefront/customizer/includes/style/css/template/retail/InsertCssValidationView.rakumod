# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.style.css.template.retail
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::customizer::includes::style::css::CssCustomizerView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_InsertCssValidationView;

class views::business::context::modules::storefront::customizer::includes::style::css::template::retail::InsertCssValidationView is views::business::context::modules::storefront::customizer::includes::style::css::CssCustomizerView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_InsertCssValidationView or views::business::context::modules::storefront::customizer::includes::style::css::template::retail::InsertCssValidationView.jclinit; }

    method jclinit() {
        return if $jci_InsertCssValidationView;
        $jci_InsertCssValidationView = True;
        views::business::context::modules::storefront::customizer::includes::style::css::CssCustomizerView.jclinit;
    }

    method initFields_InsertCssValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_InsertCssValidationView_1($transformInfoInterface is copy) {
        self.jinit_CssCustomizerView_1($transformInfoInterface);
        self.initFields_InsertCssValidationView();
        my $requestHashMap = JR.c('org::allbinary::logic::communication::http::request::NameSpaceRequestParams').new.jinit_NameSpaceRequestParams_1(self.getPageContext_0()).toHashMap_0();
        self.jf_styleValidationInterface = JR.c('org::allbinary::logic::visual::transform::template::customizer::includes::style::css::template::retail::CssStyleValidation').new.jinit_CssStyleValidation_1($requestHashMap);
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
            if ((JR.same($isValid, True))) {
                JR.c('views::business::context::modules::storefront::customizer::CustomizerUtil').getInstance_0().insert_2(self.getTransformInfoInterface_0(), self.jf_styleValidationInterface);
            }
            return $isValid;
            CATCH { default {
                my $jcaughtN71071 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71071, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71071;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN71071);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN71567 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71567, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71567;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN71567);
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
                my $jcaughtN71911 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71911, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71911;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71911);
                }
            } }
        }
    }
    method getTransformInfoInterface_0() {
        return self.views::business::context::modules::storefront::customizer::includes::style::css::CssCustomizerView::getTransformInfoInterface_0();
    }
}


JR.register('views::business::context::modules::storefront::customizer::includes::style::css::template::retail::InsertCssValidationView', views::business::context::modules::storefront::customizer::includes::style::css::template::retail::InsertCssValidationView);

