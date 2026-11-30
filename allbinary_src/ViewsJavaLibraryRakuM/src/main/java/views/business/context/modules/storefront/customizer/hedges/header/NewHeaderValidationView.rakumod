# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.hedges.header
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::customizer::hedges::header::TopBarView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_NewHeaderValidationView;

class views::business::context::modules::storefront::customizer::hedges::header::NewHeaderValidationView is views::business::context::modules::storefront::customizer::hedges::header::TopBarView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_NewHeaderValidationView or views::business::context::modules::storefront::customizer::hedges::header::NewHeaderValidationView.jclinit; }

    method jclinit() {
        return if $jci_NewHeaderValidationView;
        $jci_NewHeaderValidationView = True;
        views::business::context::modules::storefront::customizer::hedges::header::TopBarView.jclinit;
    }

    method initFields_NewHeaderValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_NewHeaderValidationView_1($transformInfoInterface is copy) {
        self.jinit_TopBarView_1($transformInfoInterface);
        self.initFields_NewHeaderValidationView();
        self.jf_heading = JR.c('org::allbinary::logic::visual::transform::template::customizer::hedges::heading::HeadingValidation').new.jinit_HeadingValidation_0();
        self;
    }
    method toXmlDoc_0() {
        return Any;
    }
    method isValid_0() {
        {
            JR.c('views::business::context::modules::storefront::customizer::CustomizerUtil').getInstance_0().insert_2(self.getTransformInfoInterface_0(), self);
            return True;
            CATCH { default {
                my $jcaughtN70749 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70749, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70749;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN70749);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1(self.jf_heading.validationInfo_0());
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN71048 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71048, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71048;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN71048);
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
        return self.views::business::context::modules::storefront::customizer::hedges::header::TopBarView::getTransformInfoInterface_0();
    }
}


JR.register('views::business::context::modules::storefront::customizer::hedges::header::NewHeaderValidationView', views::business::context::modules::storefront::customizer::hedges::header::NewHeaderValidationView);

