# Generated Code Do Not Modify
# package views.generic.user
use v6.d;
need JR;
need java::lang::Object;
need views::generic::user::UserView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_DeleteValidationUserView;

class views::generic::user::DeleteValidationUserView is views::generic::user::UserView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_userName is rw = Any;

    submethod TWEAK() { $jci_DeleteValidationUserView or views::generic::user::DeleteValidationUserView.jclinit; }

    method jclinit() {
        return if $jci_DeleteValidationUserView;
        $jci_DeleteValidationUserView = True;
        views::generic::user::UserView.jclinit;
    }

    method initFields_DeleteValidationUserView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_DeleteValidationUserView_1($transformInfoInterface is copy) {
        self.jinit_UserView_1($transformInfoInterface);
        self.initFields_DeleteValidationUserView();
        my $httpServletRequest = self.getPageContext_0().getRequest_0();
        my $hashMap = JR.c('org::allbinary::logic::communication::http::request::RequestParams').new.jinit_RequestParams_1($httpServletRequest).toHashMap_0();
        $!jf_userName = JR.c('org::allbinary::business::user::username::UserName').new.jinit_UserName_1($hashMap).get_0();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('User Name: ') ~ JR.s($!jf_userName)), self, self.jf_commonStrings.jf_CONSTRUCTOR);
        }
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
            return True;
            CATCH { default {
                my $jcaughtN71872 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71872, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71872;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate form', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN71872);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            if ((JR.same(JR.c('org::allbinary::business::user::username::UserName').getInstance_0().isValid_1($!jf_userName), True))) {
                self.jf_user = JR.c('org::allbinary::data::tables::user::UserEntityFactory').getInstance_0().getUser_1($!jf_userName);
                if ((!(self.jf_user).defined)) {
                    $stringBuffer.append_1('User does not exist.<br />');
                }
            } else {
                $stringBuffer.append_1('User Name is not valid.<br />');
            }
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN72297 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72297, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72297;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
                } else {
                    JR.throw($jcaughtN72297);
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


JR.register('views::generic::user::DeleteValidationUserView', views::generic::user::DeleteValidationUserView);

