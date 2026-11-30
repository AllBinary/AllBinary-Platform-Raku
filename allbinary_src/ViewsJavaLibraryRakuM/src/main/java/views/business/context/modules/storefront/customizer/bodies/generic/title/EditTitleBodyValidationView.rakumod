# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.bodies.generic.title
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::customizer::bodies::generic::title::TitleBodyCustomizerView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_EditTitleBodyValidationView;

class views::business::context::modules::storefront::customizer::bodies::generic::title::EditTitleBodyValidationView is views::business::context::modules::storefront::customizer::bodies::generic::title::TitleBodyCustomizerView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_EditTitleBodyValidationView or views::business::context::modules::storefront::customizer::bodies::generic::title::EditTitleBodyValidationView.jclinit; }

    method jclinit() {
        return if $jci_EditTitleBodyValidationView;
        $jci_EditTitleBodyValidationView = True;
        views::business::context::modules::storefront::customizer::bodies::generic::title::TitleBodyCustomizerView.jclinit;
    }

    method initFields_EditTitleBodyValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_EditTitleBodyValidationView_1($transformInfoInterface is copy) {
        self.jinit_TitleBodyCustomizerView_1($transformInfoInterface);
        self.initFields_EditTitleBodyValidationView();
        self;
    }
    method isValid_0() {
        {
            my $document = JR.c('views::business::context::modules::storefront::customizer::CustomizerUtil').getInstance_0().getViewDataForComponentsInObjectConfig_1(self.getTransformInfoInterface_0());
            self.jf_titleBody = JR.c('org::allbinary::logic::visual::transform::template::customizer::bodies::title::TitleBodyValidation').new.jinit_TitleBodyValidation_1($document);
            my $isValid = self.jf_titleBody.isValid_0();
            return $isValid;
            CATCH { default {
                my $jcaughtN70548 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70548, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70548;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN70548);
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
                my $jcaughtN70928 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70928, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70928;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN70928);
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
        return self.views::business::context::modules::storefront::customizer::bodies::generic::title::TitleBodyCustomizerView::getTransformInfoInterface_0();
    }
}


JR.register('views::business::context::modules::storefront::customizer::bodies::generic::title::EditTitleBodyValidationView', views::business::context::modules::storefront::customizer::bodies::generic::title::EditTitleBodyValidationView);

