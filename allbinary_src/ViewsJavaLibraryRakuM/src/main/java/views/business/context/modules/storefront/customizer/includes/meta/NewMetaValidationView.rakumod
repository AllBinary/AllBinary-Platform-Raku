# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.meta
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::customizer::includes::meta::MetaView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_NewMetaValidationView;

class views::business::context::modules::storefront::customizer::includes::meta::NewMetaValidationView is views::business::context::modules::storefront::customizer::includes::meta::MetaView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_NewMetaValidationView or views::business::context::modules::storefront::customizer::includes::meta::NewMetaValidationView.jclinit; }

    method jclinit() {
        return if $jci_NewMetaValidationView;
        $jci_NewMetaValidationView = True;
        views::business::context::modules::storefront::customizer::includes::meta::MetaView.jclinit;
    }

    method initFields_NewMetaValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_NewMetaValidationView_1($transformInfoInterface is copy) {
        self.jinit_MetaView_1($transformInfoInterface);
        self.initFields_NewMetaValidationView();
        self;
    }
    method toXmlDoc_0() {
        return Any;
    }
    method isValid_0() {
        {
            {;
                JR.c('views::business::context::modules::storefront::customizer::CustomizerUtil').getInstance_0().insert_2(self.getTransformInfoInterface_0(), self);
            }
            return True;
            CATCH { default {
                my $jcaughtN70510 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70510, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70510;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN70510);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN70820 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70820, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70820;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN70820);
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
        return self.views::business::context::modules::storefront::customizer::includes::meta::MetaView::getTransformInfoInterface_0();
    }
}


JR.register('views::business::context::modules::storefront::customizer::includes::meta::NewMetaValidationView', views::business::context::modules::storefront::customizer::includes::meta::NewMetaValidationView);

