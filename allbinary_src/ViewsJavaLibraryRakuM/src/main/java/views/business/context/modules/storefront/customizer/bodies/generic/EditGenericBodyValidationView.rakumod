# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.bodies.generic
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::customizer::bodies::generic::GenericBodyCustomizerView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_EditGenericBodyValidationView;

class views::business::context::modules::storefront::customizer::bodies::generic::EditGenericBodyValidationView is views::business::context::modules::storefront::customizer::bodies::generic::GenericBodyCustomizerView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_EditGenericBodyValidationView or views::business::context::modules::storefront::customizer::bodies::generic::EditGenericBodyValidationView.jclinit; }

    method jclinit() {
        return if $jci_EditGenericBodyValidationView;
        $jci_EditGenericBodyValidationView = True;
        views::business::context::modules::storefront::customizer::bodies::generic::GenericBodyCustomizerView.jclinit;
    }

    method initFields_EditGenericBodyValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_EditGenericBodyValidationView_1($transformInfoInterface is copy) {
        self.jinit_GenericBodyCustomizerView_1($transformInfoInterface);
        self.initFields_EditGenericBodyValidationView();
        self;
    }
    method isValid_0() {
        {
            my $document = JR.c('views::business::context::modules::storefront::customizer::CustomizerUtil').getInstance_0().getViewDataForComponentsInObjectConfig_1(self.getTransformInfoInterface_0());
            self.jf_body = JR.c('org::allbinary::logic::visual::transform::template::customizer::bodies::GenericBodyValidation').new.jinit_GenericBodyValidation_1($document);
            my $isValid = self.jf_body.isValid_0();
            return $isValid;
            CATCH { default {
                my $jcaughtN70426 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70426, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70426;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN70426);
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
                my $jcaughtN70806 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70806, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70806;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN70806);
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
        return self.views::business::context::modules::storefront::customizer::bodies::generic::GenericBodyCustomizerView::getTransformInfoInterface_0();
    }
}


JR.register('views::business::context::modules::storefront::customizer::bodies::generic::EditGenericBodyValidationView', views::business::context::modules::storefront::customizer::bodies::generic::EditGenericBodyValidationView);

