# Generated Code Do Not Modify
# package views.generic.user
use v6.d;
need JR;
need java::lang::Object;
need views::generic::user::UsersView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_UsersValidationView;

class views::generic::user::UsersValidationView is views::generic::user::UsersView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_UsersValidationView or views::generic::user::UsersValidationView.jclinit; }

    method jclinit() {
        return if $jci_UsersValidationView;
        $jci_UsersValidationView = True;
        views::generic::user::UsersView.jclinit;
    }

    method initFields_UsersValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_UsersValidationView_1($transformInfoInterface is copy) {
        self.jinit_UsersView_1($transformInfoInterface);
        self.initFields_UsersValidationView();
        self.jf_userVector = JR.c('org::allbinary::data::tables::user::UserEntityFactory').getInstance_0().getCustomers_0();
        self;
    }
    method isValid_0() {
        {
            if ((self.jf_userVector.size_0() > 0)) {
                return True;
            } else {
                return False;
            }
            CATCH { default {
                my $jcaughtN70911 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70911, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70911;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN70911);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            return 'No Users';
            CATCH { default {
                my $jcaughtN71211 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71211, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71211;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN71211);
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
        return self.views::generic::user::UsersView::getTransformInfoInterface_0();
    }
}


JR.register('views::generic::user::UsersValidationView', views::generic::user::UsersValidationView);

