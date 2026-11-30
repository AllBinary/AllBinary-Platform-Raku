# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.globals
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::customizer::includes::globals::GlobalsView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_EditGlobalsValidationView;

class views::business::context::modules::storefront::customizer::includes::globals::EditGlobalsValidationView is views::business::context::modules::storefront::customizer::includes::globals::GlobalsView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_EditGlobalsValidationView or views::business::context::modules::storefront::customizer::includes::globals::EditGlobalsValidationView.jclinit; }

    method jclinit() {
        return if $jci_EditGlobalsValidationView;
        $jci_EditGlobalsValidationView = True;
        views::business::context::modules::storefront::customizer::includes::globals::GlobalsView.jclinit;
    }

    method initFields_EditGlobalsValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_EditGlobalsValidationView_1($transformInfoInterface is copy) {
        self.jinit_GlobalsView_1($transformInfoInterface);
        self.initFields_EditGlobalsValidationView();
        self;
    }
    method isValid_0() {
        {
            my $isValid = True;
            return $isValid;
            CATCH { default {
                my $jcaughtN70253 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70253, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70253;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN70253);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN70526 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70526, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70526;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN70526);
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
        return self.views::business::context::modules::storefront::customizer::includes::globals::GlobalsView::getTransformInfoInterface_0();
    }
}


JR.register('views::business::context::modules::storefront::customizer::includes::globals::EditGlobalsValidationView', views::business::context::modules::storefront::customizer::includes::globals::EditGlobalsValidationView);

