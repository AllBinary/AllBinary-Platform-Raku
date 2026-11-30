# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.globals
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::customizer::includes::globals::GlobalsView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_NewGlobalsValidationView;

class views::business::context::modules::storefront::customizer::includes::globals::NewGlobalsValidationView is views::business::context::modules::storefront::customizer::includes::globals::GlobalsView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_NewGlobalsValidationView or views::business::context::modules::storefront::customizer::includes::globals::NewGlobalsValidationView.jclinit; }

    method jclinit() {
        return if $jci_NewGlobalsValidationView;
        $jci_NewGlobalsValidationView = True;
        views::business::context::modules::storefront::customizer::includes::globals::GlobalsView.jclinit;
    }

    method initFields_NewGlobalsValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_NewGlobalsValidationView_1($transformInfoInterface is copy) {
        self.jinit_GlobalsView_1($transformInfoInterface);
        self.initFields_NewGlobalsValidationView();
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
                my $jcaughtN70505 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70505, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70505;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN70505);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN70815 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70815, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70815;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN70815);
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
        return self.views::business::context::modules::storefront::customizer::includes::globals::GlobalsView::getTransformInfoInterface_0();
    }
}


JR.register('views::business::context::modules::storefront::customizer::includes::globals::NewGlobalsValidationView', views::business::context::modules::storefront::customizer::includes::globals::NewGlobalsValidationView);

