# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.meta
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::customizer::includes::meta::MetaView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_EditMetaValidationView;

class views::business::context::modules::storefront::customizer::includes::meta::EditMetaValidationView is views::business::context::modules::storefront::customizer::includes::meta::MetaView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_EditMetaValidationView or views::business::context::modules::storefront::customizer::includes::meta::EditMetaValidationView.jclinit; }

    method jclinit() {
        return if $jci_EditMetaValidationView;
        $jci_EditMetaValidationView = True;
        views::business::context::modules::storefront::customizer::includes::meta::MetaView.jclinit;
    }

    method initFields_EditMetaValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_EditMetaValidationView_1($transformInfoInterface is copy) {
        self.jinit_MetaView_1($transformInfoInterface);
        self.initFields_EditMetaValidationView();
        self;
    }
    method isValid_0() {
        {
            my $isValid = True;
            return $isValid;
            CATCH { default {
                my $jcaughtN70258 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70258, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70258;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN70258);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN70531 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70531, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70531;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN70531);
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
        return self.views::business::context::modules::storefront::customizer::includes::meta::MetaView::getTransformInfoInterface_0();
    }
}


JR.register('views::business::context::modules::storefront::customizer::includes::meta::EditMetaValidationView', views::business::context::modules::storefront::customizer::includes::meta::EditMetaValidationView);

