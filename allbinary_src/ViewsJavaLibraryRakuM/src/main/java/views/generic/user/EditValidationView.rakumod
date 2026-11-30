# Generated Code Do Not Modify
# package views.generic.user
use v6.d;
need JR;
need java::lang::Object;
need views::generic::user::UserView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_EditValidationView;

class views::generic::user::EditValidationView is views::generic::user::UserView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_EditValidationView or views::generic::user::EditValidationView.jclinit; }

    method jclinit() {
        return if $jci_EditValidationView;
        $jci_EditValidationView = True;
        views::generic::user::UserView.jclinit;
    }

    method initFields_EditValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_EditValidationView_1($transformInfoInterface is copy) {
        self.jinit_UserView_1($transformInfoInterface);
        self.initFields_EditValidationView();
        self;
    }
    method isValid_0() {
        {
            if ((JR.same(JR.c('org::allbinary::business::user::username::UserName').getInstance_0().isValid_1(self.getWeblisketSession_0().getUserName_0()), False))) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3('Failed to validate username', self, self.jf_commonStrings.jf_IS_VALID);
                }
                return False;
            }
            self.jf_user = JR.c('org::allbinary::data::tables::user::UserEntityFactory').getInstance_0().getUser_1(self.getWeblisketSession_0().getUserName_0());
            if ((!(self.jf_user).defined)) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3('User does not exist', self, self.jf_commonStrings.jf_IS_VALID);
                }
                return False;
            }
            if ((JR.same(self.jf_user.isValid_0(), False))) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3('User exists but is invalid - Probably manually modified', self, self.jf_commonStrings.jf_IS_VALID);
                }
                return False;
            }
            return True;
            CATCH { default {
                my $jcaughtN72135 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72135, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72135;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN72135);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            if ((JR.same(JR.c('org::allbinary::business::user::username::UserName').getInstance_0().isValid_1(self.getWeblisketSession_0().getUserName_0()), False))) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3('Failed to validate username', self, 'validationInfo()');
                }
                $stringBuffer.append_1('Session User Name is not valid - Your session data has been logged!');
            }
            if ((!(self.jf_user).defined)) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3('User does not exist', self, self.jf_commonStrings.jf_IS_VALID);
                }
                $stringBuffer.append_1('User profile does not exist - Your session data has been logged!');
            }
            if ((JR.same(self.jf_user.isValid_0(), False))) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3('User exists but is invalid - Probably manually modified', self, self.jf_commonStrings.jf_IS_VALID);
                }
                $stringBuffer.append_1(self.jf_user.validationInfo_0());
            }
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN72996 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72996, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72996;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN72996);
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
        return self.views::generic::user::UserView::getTransformInfoInterface_0();
    }
}


JR.register('views::generic::user::EditValidationView', views::generic::user::EditValidationView);

