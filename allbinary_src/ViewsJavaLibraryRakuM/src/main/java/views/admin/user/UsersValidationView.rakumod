# Generated Code Do Not Modify
# package views.admin.user
use v6.d;
need JR;
need java::lang::Object;
need views::admin::user::UsersView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_UsersValidationView;

class views::admin::user::UsersValidationView is views::admin::user::UsersView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_UsersValidationView or views::admin::user::UsersValidationView.jclinit; }

    method jclinit() {
        return if $jci_UsersValidationView;
        $jci_UsersValidationView = True;
        views::admin::user::UsersView.jclinit;
    }

    method initFields_UsersValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_UsersValidationView_1($transformInfoInterface is copy) {
        self.jinit_UsersView_1($transformInfoInterface);
        self.initFields_UsersValidationView();
        my $httpTransformInfoInterface = self.getTransformInfoInterface_0();
        my $role = $httpTransformInfoInterface.getPropertiesHashMap_0().get_1(JR.c('org::allbinary::business::user::role::UserRoleData').jsget_NAME.toString_0());
        my $userRole = JR.c('org::allbinary::business::user::role::UserRoleB').getRole_1($role);
        self.jf_userVector = JR.c('org::allbinary::data::tables::user::UserEntityFactory').getInstance_0().getUsersWithRole_1($userRole);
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
                my $jcaughtN71453 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71453, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71453;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN71453);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            return 'No Users';
            CATCH { default {
                my $jcaughtN71753 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71753, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71753;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN71753);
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
        return self.views::admin::user::UsersView::getTransformInfoInterface_0();
    }
}


JR.register('views::admin::user::UsersValidationView', views::admin::user::UsersValidationView);

