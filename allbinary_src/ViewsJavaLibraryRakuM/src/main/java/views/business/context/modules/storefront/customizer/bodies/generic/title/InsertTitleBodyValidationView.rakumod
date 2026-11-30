# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.bodies.generic.title
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::customizer::bodies::generic::title::TitleBodyCustomizerView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_InsertTitleBodyValidationView;

class views::business::context::modules::storefront::customizer::bodies::generic::title::InsertTitleBodyValidationView is views::business::context::modules::storefront::customizer::bodies::generic::title::TitleBodyCustomizerView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_InsertTitleBodyValidationView or views::business::context::modules::storefront::customizer::bodies::generic::title::InsertTitleBodyValidationView.jclinit; }

    method jclinit() {
        return if $jci_InsertTitleBodyValidationView;
        $jci_InsertTitleBodyValidationView = True;
        views::business::context::modules::storefront::customizer::bodies::generic::title::TitleBodyCustomizerView.jclinit;
    }

    method initFields_InsertTitleBodyValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_InsertTitleBodyValidationView_1($transformInfoInterface is copy) {
        self.jinit_TitleBodyCustomizerView_1($transformInfoInterface);
        self.initFields_InsertTitleBodyValidationView();
        my $requestHashMap = JR.c('org::allbinary::logic::communication::http::request::RequestParams').new.jinit_RequestParams_1(self.getPageContext_0()).toHashMap_0();
        self.jf_titleBody = JR.c('org::allbinary::logic::visual::transform::template::customizer::bodies::title::TitleBodyValidation').new.jinit_TitleBodyValidation_1($requestHashMap);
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
            my $isValid = self.jf_titleBody.isValid_0();
            if ((JR.same($isValid, True))) {
                JR.c('views::business::context::modules::storefront::customizer::CustomizerUtil').getInstance_0().insert_2(self.getTransformInfoInterface_0(), self.jf_titleBody);
            }
            return $isValid;
            CATCH { default {
                my $jcaughtN71044 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71044, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71044;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN71044);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1(self.jf_titleBody.validationInfo_0());
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN71539 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71539, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71539;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN71539);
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
                my $jcaughtN71921 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71921, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71921;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71921);
                }
            } }
        }
    }
    method getTransformInfoInterface_0() {
        return self.views::business::context::modules::storefront::customizer::bodies::generic::title::TitleBodyCustomizerView::getTransformInfoInterface_0();
    }
}


JR.register('views::business::context::modules::storefront::customizer::bodies::generic::title::InsertTitleBodyValidationView', views::business::context::modules::storefront::customizer::bodies::generic::title::InsertTitleBodyValidationView);

