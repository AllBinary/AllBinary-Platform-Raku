# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.bodies.generic.title
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::customizer::bodies::generic::title::TitleBodyCustomizerView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_NewTitleBodyValidationView;

class views::business::context::modules::storefront::customizer::bodies::generic::title::NewTitleBodyValidationView is views::business::context::modules::storefront::customizer::bodies::generic::title::TitleBodyCustomizerView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_NewTitleBodyValidationView or views::business::context::modules::storefront::customizer::bodies::generic::title::NewTitleBodyValidationView.jclinit; }

    method jclinit() {
        return if $jci_NewTitleBodyValidationView;
        $jci_NewTitleBodyValidationView = True;
        views::business::context::modules::storefront::customizer::bodies::generic::title::TitleBodyCustomizerView.jclinit;
    }

    method initFields_NewTitleBodyValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_NewTitleBodyValidationView_1($transformInfoInterface is copy) {
        self.jinit_TitleBodyCustomizerView_1($transformInfoInterface);
        self.initFields_NewTitleBodyValidationView();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('View Name: ') ~ JR.s($transformInfoInterface.getName_0())), self, 'NewTitleBodyValidationView()');
        }
        self.jf_titleBody = JR.c('org::allbinary::logic::visual::transform::template::customizer::bodies::title::TitleBodyValidation').new.jinit_TitleBodyValidation_0();
        self;
    }
    method toXmlDoc_0() {
        return Any;
    }
    method isValid_0() {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('View Name: ') ~ JR.s(self.getTransformInfoInterface_0().getName_0())), self, self.jf_commonStrings.jf_IS_VALID);
            }
            {;
                JR.c('views::business::context::modules::storefront::customizer::CustomizerUtil').getInstance_0().insert_2(self.getTransformInfoInterface_0(), self.jf_titleBody);
            }
            return True;
            CATCH { default {
                my $jcaughtN70843 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70843, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70843;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN70843);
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
                my $jcaughtN71299 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71299, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71299;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN71299);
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
        return self.views::business::context::modules::storefront::customizer::bodies::generic::title::TitleBodyCustomizerView::getTransformInfoInterface_0();
    }
}


JR.register('views::business::context::modules::storefront::customizer::bodies::generic::title::NewTitleBodyValidationView', views::business::context::modules::storefront::customizer::bodies::generic::title::NewTitleBodyValidationView);

