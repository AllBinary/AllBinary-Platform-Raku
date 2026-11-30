# Generated Code Do Not Modify
# package views.admin.customizers
use v6.d;
need JR;
need java::lang::Object;
need views::admin::customizers::CustomizersView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_CustomizersValidationView;

class views::admin::customizers::CustomizersValidationView is views::admin::customizers::CustomizersView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_CustomizersValidationView or views::admin::customizers::CustomizersValidationView.jclinit; }

    method jclinit() {
        return if $jci_CustomizersValidationView;
        $jci_CustomizersValidationView = True;
        views::admin::customizers::CustomizersView.jclinit;
    }

    method initFields_CustomizersValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_CustomizersValidationView_1($transformInfoInterface is copy) {
        self.jinit_CustomizersView_1($transformInfoInterface);
        self.initFields_CustomizersValidationView();
        self;
    }
    method isValid_0() {
        {
            if ((self.jf_customizersVector.size_0() > 0)) {
                return True;
            } else {
                return False;
            }
            CATCH { default {
                my $jcaughtN70094 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70094, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70094;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN70094);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            return 'No Customizers';
            CATCH { default {
                my $jcaughtN70387 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70387, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70387;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN70387);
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
        return self.views::admin::customizers::CustomizersView::getTransformInfoInterface_0();
    }
}


JR.register('views::admin::customizers::CustomizersValidationView', views::admin::customizers::CustomizersValidationView);

