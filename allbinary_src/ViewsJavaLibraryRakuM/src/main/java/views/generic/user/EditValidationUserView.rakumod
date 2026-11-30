# Generated Code Do Not Modify
# package views.generic.user
use v6.d;
need JR;
need java::lang::Object;
need views::generic::user::UserView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_EditValidationUserView;

class views::generic::user::EditValidationUserView is views::generic::user::UserView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_userName is rw = Any;

    submethod TWEAK() { $jci_EditValidationUserView or views::generic::user::EditValidationUserView.jclinit; }

    method jclinit() {
        return if $jci_EditValidationUserView;
        $jci_EditValidationUserView = True;
        views::generic::user::UserView.jclinit;
    }

    method initFields_EditValidationUserView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_EditValidationUserView_1($transformInfoInterface is copy) {
        self.jinit_UserView_1($transformInfoInterface);
        self.initFields_EditValidationUserView();
        $!jf_userName = self.getWeblisketSession_0().getUserName_0();
        self;
    }
    method isValid_0() {
        {
            if ((JR.same(JR.c('org::allbinary::business::user::username::UserName').getInstance_0().isValid_1($!jf_userName), True))) {
                self.jf_user = JR.c('org::allbinary::data::tables::user::UserEntityFactory').getInstance_0().getUser_1($!jf_userName);
                if ((!(self.jf_user).defined)) {
                    return False;
                }
            } else {
                return False;
            }
            return self.jf_user.isValid_0();
            CATCH { default {
                my $jcaughtN71375 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71375, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71375;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate form', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN71375);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            if (JR.c('org::allbinary::business::user::username::UserName').getInstance_0().isValid_1($!jf_userName).booleanValue_0()) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3('User Name is valid', self, 'validationInfo()');
                }
                self.jf_user = JR.c('org::allbinary::data::tables::user::UserEntityFactory').getInstance_0().getUser_1($!jf_userName);
                if ((!(self.jf_user).defined)) {
                    $stringBuffer.append_1('User does not exist.<br />');
                    return $stringBuffer.toString_0();
                }
            } else {
                $stringBuffer.append_1('User Name is not valid.<br />');
                return $stringBuffer.toString_0();
            }
            if ((JR.same(self.jf_user.isValid_0(), False))) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3('User exists but is invalid - Probably manually modified', self, 'validationInfo()');
                }
                $stringBuffer.append_1('User data is not valid - Please call administrator.<br />');
                $stringBuffer.append_1(self.jf_user.validationInfo_0());
            }
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN71810 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71810, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71810;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
                } else {
                    JR.throw($jcaughtN71810);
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


JR.register('views::generic::user::EditValidationUserView', views::generic::user::EditValidationUserView);

