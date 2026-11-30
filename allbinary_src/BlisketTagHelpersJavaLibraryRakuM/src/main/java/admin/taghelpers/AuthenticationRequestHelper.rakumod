# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelper;
my $jci_AuthenticationRequestHelper;

class admin::taghelpers::AuthenticationRequestHelper is admin::taghelpers::TagHelper {
    has $.jf_logUtil is rw = Any;
    has $.jf_abeClientInformation is rw = Any;
    has $.jf_weblisketSession is rw = Any;
    has $.jf_request is rw = Any;

    submethod TWEAK() { $jci_AuthenticationRequestHelper or admin::taghelpers::AuthenticationRequestHelper.jclinit; }

    method jclinit() {
        return if $jci_AuthenticationRequestHelper;
        $jci_AuthenticationRequestHelper = True;
        admin::taghelpers::TagHelper.jclinit;
    }

    method initFields_AuthenticationRequestHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_abeClientInformation = JR.c('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory').getInstance_0();
        self;
    }
    multi method jinit_AuthenticationRequestHelper_2($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }, $pageContext is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::jsp::PageContext')) }) {
        self.jinit_TagHelper_0();
        self.initFields_AuthenticationRequestHelper();
        $!jf_weblisketSession = JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSession').new.jinit_WeblisketSession_2($hashMap, $pageContext);
        $!jf_request = $pageContext.getRequest_0();
        self;
    }
    multi method jinit_AuthenticationRequestHelper_2($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }, $httpServletRequest is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::http::HttpServletRequest')) }) {
        self.jinit_TagHelper_0();
        self.initFields_AuthenticationRequestHelper();
        $!jf_weblisketSession = JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSession').new.jinit_WeblisketSession_2($hashMap, $httpServletRequest);
        $!jf_request = $httpServletRequest;
        self;
    }
    method generateNewPassword_0() {
        if (((($!jf_weblisketSession).defined) && (($!jf_weblisketSession.getId_0()).defined))) {
            my $startIndex = $!jf_weblisketSession.getId_0().length_0();
            if (($startIndex >= 8)) {
                return $!jf_weblisketSession.getId_0().substring_1(JR.i32($startIndex - 8));
            } else {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Error Generating New Password'));
            }
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Session Available For Generating New Password'));
        }
    }
    method newPassword_0() {
        {
            my $userName = $!jf_request.getParameter_1(JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSessionData').jsget_REMOVABLEUSERNAME);
            my $email = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::UserData').jsget_MAINEMAIL);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPER)) {
                $!jf_logUtil.putF_3((JR.s('Generating New Password For: ') ~ JR.s($userName)), self, 'newPassword()');
            }
            my $userEntityInterface = JR.c('org::allbinary::data::tables::user::UserEntityFactory').getInstance_0();
            my $userInterface = $userEntityInterface.getUser_1($userName);
            if (($userInterface.getMainEmail_0().compareTo_1($email) != 0)) {
                if (((($userInterface.getSecondaryEmail_0()).defined) && ($userInterface.getSecondaryEmail_0().compareTo_1($email) != 0))) {
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPER)) {
                        $!jf_logUtil.putF_3('Requested Email Is Not In User Profile', self, 'newPassword()');
                    }
                    return False;
                }
            }
            my $newPassword = self.generateNewPassword_0();
            $userInterface.setPassword_1($newPassword);
            my $newPasswordHashMap = $userInterface.toPasswordHashMap_0();
            JR.c('org::allbinary::data::tables::user::UserEntityFactory').getInstance_0().update_2($userName, $newPasswordHashMap);
            JR.c('org::allbinary::logic::communication::smtp::email::NewPasswordEmail').new.jinit_NewPasswordEmail_3($!jf_abeClientInformation, $userInterface, $newPassword).process_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPER)) {
                $!jf_logUtil.putF_3((JR.s('Generated New Password For: ') ~ JR.s($userName)), self, 'newPassword()');
            }
            return True;
            CATCH { default {
                my $jcaughtN73207 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73207, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73207;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'newPassword()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN73207);
                }
            } }
        }
    }
    method changePassword_0() {
        {
            my $userName = $!jf_request.getParameter_1(JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSessionData').jsget_REMOVABLEUSERNAME);
            my $passwordString = $!jf_request.getParameter_1(JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSessionData').jsget_REMOVABLEPASSWORD);
            my $newPassword = $!jf_request.getParameter_1(JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSessionData').jsget_REMOVABLENEWPASSWORD);
            my $newReenteredPassword = $!jf_request.getParameter_1(JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSessionData').jsget_REMOVABLEREENTERNEWPASSWORD);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPER)) {
                $!jf_logUtil.putF_3((JR.s('Changing Password For User: ') ~ JR.s($userName)), self, 'changePassword()');
            }
            my $password = JR.c('org::allbinary::business::user::password::Password').new.jinit_Password_1($newPassword);
            if ((!$password.isValid_0().booleanValue_0())) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPER)) {
                    $!jf_logUtil.putF_3('New Password Is Not Valid', self, 'changePassword()');
                }
                return False;
            }
            if (($newPassword.compareTo_1($newReenteredPassword) != 0)) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPER)) {
                    $!jf_logUtil.putF_3('New Password Fields Do Not Match', self, 'changePassword()');
                }
                return False;
            }
            my $sessionPassword = $!jf_weblisketSession.getPassword_0();
            my $userEntityInterface = JR.c('org::allbinary::data::tables::user::UserEntityFactory').getInstance_0();
            my $userInterface = $userEntityInterface.getUser_1($userName);
            my $login = $userEntityInterface.login_2($userName, $passwordString);
            if (($login.compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_LOGINSUCCESS) == 0)) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPER)) {
                    $!jf_logUtil.putF_3('Authentication Successful', self, 'changePassword()');
                }
                my $newPasswordHashMap = $password.toHashMap_1(Any);
                JR.c('org::allbinary::data::tables::user::UserEntityFactory').getInstance_0().update_2($userName, $newPasswordHashMap);
                JR.c('org::allbinary::logic::communication::smtp::email::NewPasswordEmail').new.jinit_NewPasswordEmail_3($!jf_abeClientInformation, $userInterface, $newPassword).process_0();
                return True;
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPER)) {
                $!jf_logUtil.putF_3('Authentication Failed', self, 'changePassword()');
            }
            return False;
            CATCH { default {
                my $jcaughtN74375 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74375, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74375;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4('Authentication Failed', self, 'changePassword()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN74375);
                }
            } }
        }
    }
    method isRoleValid_3($userName is copy, $password is copy, $roles is copy) {
        {
            my $userEntityInterface = JR.c('org::allbinary::data::tables::user::UserEntityFactory').getInstance_0();
            my $userInterface = $userEntityInterface.getUser_1($userName);
            if ((!($userInterface.getRole_0()).defined)) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPER)) {
                    $!jf_logUtil.putF_3((JR.s((JR.s((JR.s('Role is null: ') ~ JR.str($userInterface.getRole_0()))) ~ JR.s(' Valid Roles: '))) ~ JR.s($roles.toString_0())), self, 'isRoleValid()');
                }
                return False;
            }
            my $basicUserRoleArray = $roles.toArray_0();
            my $size = $basicUserRoleArray.elems;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $nextRole = $basicUserRoleArray[$index];
                if ($userInterface.getRole_0().getBasicUserRole_0().equals_1($nextRole)) {
                    $userInterface.validateSession_1($!jf_weblisketSession);
                    $!jf_request.removeAttribute_1(JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSessionData').jsget_REMOVABLEUSERNAME);
                    $!jf_request.removeAttribute_1(JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSessionData').jsget_REMOVABLEPASSWORD);
                    return True;
                }
            }
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPER)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Role is not valid: ');
                $stringBuffer.append_1($userInterface.getRole_0().toString_0());
                $stringBuffer.append_1(' Valid Roles: ');
                $stringBuffer.append_1($roles.toString_0());
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'isRoleValid()');
            }
            return False;
            CATCH { default {
                my $jcaughtN75977 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75977, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75977;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'isRoleValid()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN75977);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::AuthenticationRequestHelper', admin::taghelpers::AuthenticationRequestHelper);

