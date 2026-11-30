# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelper;
my $jci_AuthenticationHelper;

class admin::taghelpers::AuthenticationHelper is admin::taghelpers::TagHelper {
    has $.jf_logUtil is rw = Any;
    has $.jf_weblisketSession is rw = Any;
    has $.jf_authenticated is rw = Any;
    has $.jf_sessionUserName is rw = Any;
    has $.jf_role is rw = Any;
    has $.jf_timeout is rw = Any;
    has $.jf_attemptsInteger is rw = Any;

    submethod TWEAK() { $jci_AuthenticationHelper or admin::taghelpers::AuthenticationHelper.jclinit; }

    method jclinit() {
        return if $jci_AuthenticationHelper;
        $jci_AuthenticationHelper = True;
        admin::taghelpers::TagHelper.jclinit;
    }

    method initFields_AuthenticationHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    multi method jinit_AuthenticationHelper_2($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }, $pageContext is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::jsp::PageContext')) }) {
        self.jinit_AuthenticationHelper_2($hashMap, $pageContext.getRequest_0());
        self;
    }
    multi method jinit_AuthenticationHelper_2($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }, $httpServletRequest is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::http::HttpServletRequest')) }) {
        self.jinit_TagHelper_0();
        self.initFields_AuthenticationHelper();
        $!jf_weblisketSession = JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSession').new.jinit_WeblisketSession_2($hashMap, $httpServletRequest);
        self.getFormData_0();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_AUTHENTICATION)) {
            $!jf_logUtil.putF_3(self.outputSessionInfo_0(), self, self.jf_commonStrings.jf_CONSTRUCTOR);
        }
        self;
    }
    method getFormData_0() {
        $!jf_authenticated = $!jf_weblisketSession.getAuthentication_0();
        $!jf_sessionUserName = $!jf_weblisketSession.getUserName_0();
        $!jf_role = $!jf_weblisketSession.getRole_0();
        $!jf_attemptsInteger = $!jf_weblisketSession.getAttempts_0();
        $!jf_timeout = $!jf_weblisketSession.getTimeout_0();
    }
    method invalidateSession_0() {
        {
            $!jf_weblisketSession.clear_0();
            return JR.c('javax::servlet::jsp::tagext::TagSupport').jsget_EVAL_BODY_INCLUDE;
            CATCH { default {
                my $jcaughtN73276 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73276, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73276;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_AUTHENTICATIONERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'invalidateSession()', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN73276);
                }
            } }
        }
    }
    method isSessionOld_0() {
        if ((($!jf_role).defined)) {
            my $timeCreated = $!jf_weblisketSession.getCreationTime_0();
            my $sessionTimout = $!jf_role.getSessionTimeout_0();
            my $calendar = JR.c('java::util::Calendar').getInstance_0();
            my $timeFirst = JR.i64($calendar.getTimeInMillis_0() - $sessionTimout);
            if (($timeFirst > $timeCreated)) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_AUTHENTICATION)) {
                    my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                    $stringBuffer.append_1('Session Is Old - Timeout: ');
                    $stringBuffer.appendlong_1($sessionTimout);
                    $stringBuffer.append_1(' Eval: ');
                    $stringBuffer.appendlong_1($timeFirst);
                    $stringBuffer.append_1(' > ');
                    $stringBuffer.appendlong_1($timeCreated);
                    $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'isSessionOld()');
                }
                return True;
            }
        } else {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_AUTHENTICATION)) {
                $!jf_logUtil.putF_3('Role Is Not In Session', self, 'isSessionOld()');
            }
        }
        return self.isRarelyUsedSession_0();
    }
    method isRarelyUsedSession_0() {
        if ((($!jf_role).defined)) {
            my $timeCreated = $!jf_weblisketSession.getCreationTime_0();
            my $lastAccess = $!jf_weblisketSession.getLastAccessedTime_0();
            my $inactivityAllowed = $!jf_role.getSessionInactivityTimeout_0();
            my $calendar = JR.c('java::util::Calendar').getInstance_0();
            my $timeFirst = JR.i64($calendar.getTimeInMillis_0() - $lastAccess);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_AUTHENTICATION)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Session Is Rarely Used - Timeout: ');
                $stringBuffer.appendlong_1($lastAccess);
                $stringBuffer.append_1(' Eval: ');
                $stringBuffer.appendlong_1($timeFirst);
                $stringBuffer.append_1(' > ');
                $stringBuffer.appendlong_1($inactivityAllowed);
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'isRarelyUsedSession()');
            }
        } else {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_AUTHENTICATION)) {
                $!jf_logUtil.putF_3('Role Is Not In Session', self, 'isRarelyUsedSession()');
            }
        }
        return False;
    }
    method validRole_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Trying New login<p/>');
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN75021 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75021, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75021;
            my $error = 'Failed to set valid role';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_AUTHENTICATIONERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'validRole()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN75021);
                }
            } }
        }
    }
    method invalidRole_0() {
        {
            $!jf_weblisketSession.setAuthenticated_1(False);
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Sorry your username and password is invalid on this page. ');
            $stringBuffer.append_1('Trying New login<p/>');
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN75348 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75348, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75348;
            my $error = 'Failed to set role invalid';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_AUTHENTICATIONERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'invalidRole()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN75348);
                }
            } }
        }
    }
    method isAuthenticated_0() {
        if (JR.c('org::allbinary::logic::java::bool::BooleanUtil').getInstance_0().getFromString_1($!jf_authenticated)) {
            return True;
        } else {
            return False;
        }
    }
    method isAuthenticationSessionValid_1($roles is copy) {
        {
            if ((($!jf_role).defined)) {
                if (self.isAuthenticated_0()) {
                    if ((($!jf_sessionUserName).defined)) {
                        my $basicUserRole = $!jf_role.getBasicUserRole_0();
                        my $basicUserRoleArray = $roles.toArray_0();
                        my $size = $basicUserRoleArray.elems;
                        {
                            my $index = 0;
                            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                            my $mustBeOfRole = $basicUserRoleArray[$index];
                            if ($basicUserRole.equals_1($mustBeOfRole)) {
                                if ($basicUserRole.equals_1(JR.c('org::allbinary::business::user::role::UserRoleFactory').getInstance_0().jf_CUSTOMER)) {
                                    my $userEntityInterface = JR.c('org::allbinary::data::tables::user::UserEntityFactory').getInstance_0();
                                    my $userInterface = $userEntityInterface.getUser_1($!jf_sessionUserName);
                                    if ((!$userInterface.isSessionValid_0().booleanValue_0())) {
                                        return False;
                                    }
                                }
                                return True;
                            }
                        }
                        }
                    }
                    return False;
                }
            } else {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_AUTHENTICATION)) {
                    $!jf_logUtil.putF_3('Role Is Not In Session', self, 'isAuthenticationSessionValid()');
                }
            }
            return False;
            CATCH { default {
                my $jcaughtN75837 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75837, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75837;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_AUTHENTICATIONERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'isAuthenticatedSessionValid()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN75837);
                }
            } }
        }
    }
    method nextAttempt_0() {
        if (((($!jf_attemptsInteger).defined) && ($!jf_attemptsInteger.intValue_0() > 0))) {
            $!jf_weblisketSession.setAttempts_1(JR.i32($!jf_attemptsInteger.intValue_0() + 1));
        } else {
            $!jf_weblisketSession.setAttempts_1(1);
        }
    }
    method processIfNewLogin_2($userName is copy, $password is copy) {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_AUTHENTICATIONERROR)) {
                $!jf_logUtil.putF_3((JR.s('Starting: ') ~ JR.s($userName)), self, 'processIfNewLogin()');
            }
            if (((((($userName).defined) && ($userName.compareTo_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING) != 0)) && (($password).defined)) && ($password.compareTo_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING) != 0))) {
                my $login = Any;
                my $userEntityInterface = JR.c('org::allbinary::data::tables::user::UserEntityFactory').getInstance_0();
                $login = $userEntityInterface.login_2($userName, $password);
                if (($login.compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_LOGINSUCCESS) == 0)) {
                    my $userInterface = $userEntityInterface.getUser_1($userName);
                    if ($userInterface.isSessionValid_0().booleanValue_0()) {
                        $!jf_weblisketSession.setAttempts_1(0);
                        return True;
                    }
                }
                self.nextAttempt_0();
                return False;
            }
            self.nextAttempt_0();
            return False;
            CATCH { default {
                my $jcaughtN77064 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77064, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77064;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_AUTHENTICATIONERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'processIfNewLogin()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN77064);
                }
            } }
        }
    }
    method processInvalidation_0() {
        {
            if (JR.c('org::allbinary::logic::java::bool::BooleanUtil').getInstance_0().getFromString_1($!jf_timeout)) {
                self.invalidateSession_0();
                return True;
            }
            {;
                $!jf_weblisketSession.setTimeout_1(JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_TRUE_STRING);
                return False;
            }
            CATCH { default {
                my $jcaughtN77998 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77998, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77998;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_AUTHENTICATIONERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'processInvalidation()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN77998);
                }
            } }
        }
    }
    method outputSessionInfo_0() {
        {
            my $calendar = JR.c('java::util::Calendar').getInstance_0();
            my $timeCreated = $!jf_weblisketSession.getCreationTime_0();
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            my $lastAccess = $!jf_weblisketSession.getLastAccessedTime_0();
            $stringBuffer.append_1((JR.s((JR.s('Time Since Last Access: ') ~ JR.str((JR.i64($calendar.getTimeInMillis_0() - $lastAccess))))) ~ JR.s("<br/>\n")));
            if ((($!jf_role).defined)) {
                $stringBuffer.append_1('Auth: ');
                $stringBuffer.append_1($!jf_authenticated);
                $stringBuffer.append_1(' UserName: ');
                $stringBuffer.append_1($!jf_sessionUserName);
                $stringBuffer.append_1(' Role: ');
                $stringBuffer.append_1($!jf_role.toString_0());
                $stringBuffer.append_1("<br/>\n");
                $stringBuffer.append_1('Time Left: ');
                $stringBuffer.appendlong_1((JR.i64($!jf_role.getSessionTimeout_0() - (JR.i64($calendar.getTimeInMillis_0() - $timeCreated)))));
                $stringBuffer.append_1("<br/>\n");
                $stringBuffer.append_1('Inactivity Time Allowed: ');
                $stringBuffer.appendlong_1($!jf_role.getSessionTimeout_0());
                $stringBuffer.append_1("<br/>\n");
                $stringBuffer.append_1('Inactivity Time Allowed: ');
                $stringBuffer.appendlong_1($!jf_role.getSessionInactivityTimeout_0());
                $stringBuffer.append_1("<br/>\n");
            } else {
                $stringBuffer.append_1("Role Is Not Set<br/>\n");
            }
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN78373 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78373, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78373;
            return 'Error';
                } else {
                    JR.throw($jcaughtN78373);
                }
            } }
        }
    }
    method getRole_0() {
        return $!jf_role;
    }
}


JR.register('admin::taghelpers::AuthenticationHelper', admin::taghelpers::AuthenticationHelper);

