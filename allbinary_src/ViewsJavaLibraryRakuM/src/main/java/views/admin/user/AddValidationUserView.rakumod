# Generated Code Do Not Modify
# package views.admin.user
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::HttpContextView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_AddValidationUserView;

class views::admin::user::AddValidationUserView is views::business::context::HttpContextView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_user is rw = Any;

    submethod TWEAK() { $jci_AddValidationUserView or views::admin::user::AddValidationUserView.jclinit; }

    method jclinit() {
        return if $jci_AddValidationUserView;
        $jci_AddValidationUserView = True;
        views::business::context::HttpContextView.jclinit;
    }

    method initFields_AddValidationUserView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_AddValidationUserView_1($transformInfoInterface is copy) {
        self.jinit_HttpContextView_1($transformInfoInterface);
        self.initFields_AddValidationUserView();
        $!jf_user = JR.c('org::allbinary::business::user::NewUserFactory').getInstance_1($transformInfoInterface);
        self;
    }
    method isValid_0() {
        {
            if (((JR.c('org::allbinary::data::tables::user::UserEntityFactory').getInstance_0().getUser_1($!jf_user.getUserName_0())).defined)) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3('User already in existance.', self, self.jf_commonStrings.jf_IS_VALID);
                }
                return False;
            }
            if ((JR.same($!jf_user.isValid_0(), False))) {
                return False;
            }
            return True;
            CATCH { default {
                my $jcaughtN71523 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71523, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71523;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN71523);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            if (((JR.c('org::allbinary::data::tables::user::UserEntityFactory').getInstance_0().getUser_1($!jf_user.getUserName_0())).defined)) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3('User already exists', self, 'validationInfo()');
                }
                $stringBuffer.append_1('The User Name you selected is already in use.<br/>  Please select another User Name.<br />');
            }
            if ((JR.same($!jf_user.isValid_0(), False))) {
                $stringBuffer.append_1($!jf_user.validationInfo_0());
            }
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN72027 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72027, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72027;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN72027);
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
        return self.views::business::context::HttpContextView::getTransformInfoInterface_0();
    }
}


JR.register('views::admin::user::AddValidationUserView', views::admin::user::AddValidationUserView);

