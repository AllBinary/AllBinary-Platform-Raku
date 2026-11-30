# Generated Code Do Not Modify
# package views.admin.user
use v6.d;
need JR;
need java::lang::Object;
need views::admin::user::UserView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_EditValidationUserView;

class views::admin::user::EditValidationUserView is views::admin::user::UserView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_userName is rw = Any;

    submethod TWEAK() { $jci_EditValidationUserView or views::admin::user::EditValidationUserView.jclinit; }

    method jclinit() {
        return if $jci_EditValidationUserView;
        $jci_EditValidationUserView = True;
        views::admin::user::UserView.jclinit;
    }

    method initFields_EditValidationUserView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_EditValidationUserView_1($transformInfoInterface is copy) {
        self.jinit_UserView_1($transformInfoInterface);
        self.initFields_EditValidationUserView();
        my $httpServletRequest = self.getPageContext_0().getRequest_0();
        my $hashMap = JR.c('org::allbinary::logic::communication::http::request::RequestParams').new.jinit_RequestParams_1($httpServletRequest).toHashMap_0();
        $!jf_userName = JR.c('org::allbinary::business::user::username::UserName').new.jinit_UserName_1($hashMap).get_0();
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
                my $jcaughtN71742 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71742, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71742;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate form', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN71742);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            if ((JR.same(JR.c('org::allbinary::business::user::username::UserName').getInstance_0().isValid_1($!jf_userName), True))) {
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
                my $jcaughtN72184 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72184, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72184;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
                } else {
                    JR.throw($jcaughtN72184);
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
        return self.views::admin::user::UserView::getTransformInfoInterface_0();
    }
}


JR.register('views::admin::user::EditValidationUserView', views::admin::user::EditValidationUserView);

