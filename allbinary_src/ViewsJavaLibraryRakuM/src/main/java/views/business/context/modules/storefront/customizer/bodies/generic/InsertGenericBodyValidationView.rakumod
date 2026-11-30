# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.bodies.generic
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::customizer::bodies::generic::GenericBodyCustomizerView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_InsertGenericBodyValidationView;

class views::business::context::modules::storefront::customizer::bodies::generic::InsertGenericBodyValidationView is views::business::context::modules::storefront::customizer::bodies::generic::GenericBodyCustomizerView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_InsertGenericBodyValidationView or views::business::context::modules::storefront::customizer::bodies::generic::InsertGenericBodyValidationView.jclinit; }

    method jclinit() {
        return if $jci_InsertGenericBodyValidationView;
        $jci_InsertGenericBodyValidationView = True;
        views::business::context::modules::storefront::customizer::bodies::generic::GenericBodyCustomizerView.jclinit;
    }

    method initFields_InsertGenericBodyValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_InsertGenericBodyValidationView_1($transformInfoInterface is copy) {
        self.jinit_GenericBodyCustomizerView_1($transformInfoInterface);
        self.initFields_InsertGenericBodyValidationView();
        my $requestHashMap = JR.c('org::allbinary::logic::communication::http::request::RequestParams').new.jinit_RequestParams_1(self.getPageContext_0()).toHashMap_0();
        self.jf_body = JR.c('org::allbinary::logic::visual::transform::template::customizer::bodies::GenericBodyValidation').new.jinit_GenericBodyValidation_1($requestHashMap);
        self;
    }
    method toXmlDoc_0() {
        return Any;
    }
    method isValid_0() {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3('Started Validation', self, self.jf_commonStrings.jf_IS_VALID);
            }
            my $isValid = self.jf_body.isValid_0();
            if ((JR.same($isValid, True))) {
                JR.c('views::business::context::modules::storefront::customizer::CustomizerUtil').getInstance_0().insert_2(self.getTransformInfoInterface_0(), self.jf_body);
            }
            return $isValid;
            CATCH { default {
                my $jcaughtN70922 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70922, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70922;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN70922);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1(self.jf_body.validationInfo_0());
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN71417 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71417, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71417;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN71417);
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
                my $jcaughtN71799 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71799, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71799;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71799);
                }
            } }
        }
    }
    method getTransformInfoInterface_0() {
        return self.views::business::context::modules::storefront::customizer::bodies::generic::GenericBodyCustomizerView::getTransformInfoInterface_0();
    }
}


JR.register('views::business::context::modules::storefront::customizer::bodies::generic::InsertGenericBodyValidationView', views::business::context::modules::storefront::customizer::bodies::generic::InsertGenericBodyValidationView);

