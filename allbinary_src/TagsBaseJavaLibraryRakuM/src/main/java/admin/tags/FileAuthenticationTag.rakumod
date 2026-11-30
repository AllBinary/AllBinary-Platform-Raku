# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need tags::CustomTagSupport;
my $jci_FileAuthenticationTag;

class admin::tags::FileAuthenticationTag is tags::CustomTagSupport {
    has $.jf_logUtil is rw = Any;
    has $.jf_attemptsInteger is rw = Any;
    has $.jf_weblisketSession is rw = Any;
    has $.jf_request is rw = Any;
    has $.jf_command is rw = Any;
    has $.jf_userName is rw = Any;
    has $.jf_password is rw = Any;
    has $.jf_newPassword is rw = Any;
    has $.jf_authenticated is rw = Any;
    has $.jf_sessionUserName is rw = Any;
    has $.jf_role is rw = Any;
    has $.jf_timeout is rw = Any;
    has $.jf_roles is rw = Any;

    submethod TWEAK() { $jci_FileAuthenticationTag or admin::tags::FileAuthenticationTag.jclinit; }

    method jclinit() {
        return if $jci_FileAuthenticationTag;
        $jci_FileAuthenticationTag = True;
        tags::CustomTagSupport.jclinit;
    }

    method initFields_FileAuthenticationTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_FileAuthenticationTag_0() {
        self.jinit_CustomTagSupport_0();
        self.initFields_FileAuthenticationTag();
        self;
    }
    method setCommand_1($command is copy) {
        $!jf_command = $command;
    }
    method setUserName_1($userName is copy) {
        $!jf_userName = $userName;
    }
    method setPassword_1($value is copy) {
        $!jf_password = $value;
    }
    method setNewPassword_1($value is copy) {
        $!jf_newPassword = $value;
    }
    method setRoles_1($values is copy) {
        $!jf_roles = $values;
    }
    method makeSessionValid_2($storedRole is copy, $userName is copy) {
        $!jf_weblisketSession.setAuthenticated_0();
        $!jf_weblisketSession.setRole_1($storedRole);
        $!jf_weblisketSession.setUserName_1($userName);
        $!jf_request.removeAttribute_1(JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSessionData').jsget_REMOVABLEUSERNAME);
        $!jf_request.removeAttribute_1(JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSessionData').jsget_REMOVABLEPASSWORD);
    }
    method getFormData_0() {
        $!jf_authenticated = $!jf_weblisketSession.getAuthentication_0();
        $!jf_sessionUserName = $!jf_weblisketSession.getUserName_0();
        $!jf_role = $!jf_weblisketSession.getRole_0();
        $!jf_attemptsInteger = $!jf_weblisketSession.getAttempts_0();
        $!jf_timeout = $!jf_weblisketSession.getTimeout_0();
    }
    method nextAttempt_0() {
        if (((($!jf_attemptsInteger).defined) && ($!jf_attemptsInteger.intValue_0() > 0))) {
            $!jf_weblisketSession.setAttempts_1(JR.i32($!jf_attemptsInteger.intValue_0() + 1));
        } else {
            $!jf_weblisketSession.setAttempts_1(1);
        }
    }
    method changePassword_0() {
        {
            my $userName = $!jf_request.getParameter_1(JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSessionData').jsget_REMOVABLEUSERNAME);
            my $password = $!jf_request.getParameter_1(JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSessionData').jsget_REMOVABLEPASSWORD);
            my $newPassword = $!jf_request.getParameter_1(JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSessionData').jsget_REMOVABLENEWPASSWORD);
            my $newReenteredPassword = $!jf_request.getParameter_1(JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSessionData').jsget_REMOVABLEREENTERNEWPASSWORD);
            if (($newPassword.compareTo_1($newReenteredPassword) != 0)) {
                return False;
            }
            my $installerInfo = JR.c('org::allbinary::business::init::InstallerInfo').new.jinit_InstallerInfo_0();
            if ($installerInfo.isValid_2($userName, $password)) {
                $installerInfo.setPassword_1($newPassword);
                $installerInfo.write_0();
                $!jf_weblisketSession.setUserName_1($userName);
                $!jf_weblisketSession.setPassword_1($newPassword);
                return True;
            }
            return False;
            CATCH { default {
                my $jcaughtN72339 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72339, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN72339;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN72339, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72339;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'invalidateSession()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN72339);
                }
            } }
        }
    }
    method invalidateSession_0() {
        {
            $!jf_weblisketSession.clear_0();
            return JR.c('javax::servlet::jsp::tagext::TagSupport').jsget_EVAL_BODY_INCLUDE.intValue_0();
            CATCH { default {
                my $jcaughtN73131 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73131, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73131;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'invalidateSession()', $e);
            }
            return JR.c('javax::servlet::jsp::tagext::TagSupport').jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN73131);
                }
            } }
        }
    }
    method isSessionOld_0() {
        {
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
                    return True.booleanValue_0();
                }
            } else {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_AUTHENTICATION)) {
                    $!jf_logUtil.putF_3('Role Is Not In Session', self, 'isSessionOld()');
                }
            }
            return self.isRarelyUsedSession_0().booleanValue_0();
            CATCH { default {
                my $jcaughtN73407 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73407, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73407;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'isSessionOld()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN73407);
                }
            } }
        }
    }
    method isRarelyUsedSession_0() {
        if ((($!jf_role).defined)) {
            my $timeCreated = $!jf_weblisketSession.getCreationTime_0();
            my $lastAccess = $!jf_weblisketSession.getLastAccessedTime_0();
            my $timePassed = $!jf_role.getSessionInactivityTimeout_0();
            my $calendar = JR.c('java::util::Calendar').getInstance_0();
            my $timeFirst = JR.i64($calendar.getTimeInMillis_0() - $lastAccess);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_AUTHENTICATION)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Session Is Rarely Used - Timeout: ');
                $stringBuffer.appendlong_1($lastAccess);
                $stringBuffer.append_1(' Eval: ');
                $stringBuffer.appendlong_1($timeFirst);
                $stringBuffer.append_1(' > ');
                $stringBuffer.appendlong_1($timePassed);
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'isRarelyUsedSession()');
            }
        } else {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_AUTHENTICATION)) {
                $!jf_logUtil.putF_3('Role Is Not In Session', self, 'isRarelyUsedSession()');
            }
        }
        return False;
    }
    method isRoleValid_0() {
        {
            self.makeSessionValid_2(JR.c('org::allbinary::business::user::role::BasicUserRoleFactory').getInstance_0().jf_INSTALLER, $!jf_userName);
            return True.booleanValue_0();
            CATCH { default {
                my $jcaughtN75073 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75073, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75073;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'isRoleValid()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN75073);
                }
            } }
        }
    }
    method validRole_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Trying New login<p>');
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN75360 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75360, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75360;
            my $error = 'Failed to set valid role';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'validRole()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN75360);
                }
            } }
        }
    }
    method invalidRole_0() {
        {
            $!jf_weblisketSession.setAuthenticated_1(False);
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Sorry your username and password is invalid on this page.');
            $stringBuffer.append_1('Trying New login<p>');
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN75698 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75698, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75698;
            my $error = 'Failed to set role invalid';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'invalidRole()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN75698);
                }
            } }
        }
    }
    method isAuthenticationSessionValid_0() {
        {
            if (JR.c('org::allbinary::logic::java::bool::BooleanUtil').getInstance_0().getFromString_1($!jf_authenticated)) {
                my $size = $!jf_roles.size_0();
                {
                    my $index = 0;
                    loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                    my $mustBeOfRole = $!jf_roles.get_1($index);
                    if (((($!jf_sessionUserName).defined) && $!jf_role.equals_1($mustBeOfRole))) {
                        return True.booleanValue_0();
                    }
                }
                }
                return False.booleanValue_0();
            }
            return False.booleanValue_0();
            CATCH { default {
                my $jcaughtN76089 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76089, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76089;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'isAuthenticationSessionValid()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN76089);
                }
            } }
        }
    }
    method processIfNewLogin_0() {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.putF_3((JR.s((JR.s((JR.s('Starting for User: ') ~ JR.s($!jf_userName))) ~ JR.s(' Attempt: '))) ~ JR.str($!jf_weblisketSession.getAttempts_0())), self, 'processIfNewLogin()');
            }
            if (((((($!jf_userName).defined) && ($!jf_userName.compareTo_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING) != 0)) && (($!jf_password).defined)) && ($!jf_password.compareTo_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING) != 0))) {
                my $login = Any;
                my $installerInfo = JR.c('org::allbinary::business::init::InstallerInfo').new.jinit_InstallerInfo_0();
                if ($installerInfo.isValid_2($!jf_userName, $!jf_password)) {
                    $login = JR.c('org::allbinary::globals::GLOBALS2').jsget_LOGINSUCCESS;
                } else {
                    $login = JR.c('org::allbinary::globals::GLOBALS2').jsget_LOGINFAILED;
                }
                if (($login.compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_LOGINSUCCESS) == 0)) {
                    $!jf_weblisketSession.setAttempts_1(0);
                    return True.booleanValue_0();
                }
                self.nextAttempt_0();
                return False.booleanValue_0();
            }
            self.nextAttempt_0();
            return False.booleanValue_0();
            CATCH { default {
                my $jcaughtN76696 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76696, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76696;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'processIfNewLogin()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN76696);
                }
            } }
        }
    }
    method processInvalidation_0() {
        {
            if (JR.c('org::allbinary::logic::java::bool::BooleanUtil').getInstance_0().getFromString_1($!jf_timeout)) {
                self.invalidateSession_0();
                return True.booleanValue_0();
            }
            {;
                $!jf_weblisketSession.setTimeout_1(JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_TRUE_STRING);
                return False.booleanValue_0();
            }
            CATCH { default {
                my $jcaughtN77640 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77640, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77640;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'isSetToInvalidate()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN77640);
                }
            } }
        }
    }
    method doStartTag_0() {
        {
            my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
            $!jf_request = self.jf_pageContext.getRequest_0();
            $!jf_weblisketSession = JR.c('org::allbinary::logic::communication::http::request::session::BasicWeblisketSession').new.jinit_BasicWeblisketSession_1(self.jf_pageContext);
            self.getFormData_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                $!jf_logUtil.putF_3('Started', self, self.jf_tagStrings.jf_DO_START_TAG);
            }
            if ((($!jf_command).defined)) {
                if (($!jf_command.compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_CHANGEPASSWORD) == 0)) {
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                        $!jf_logUtil.putF_3('Change Password', self, self.jf_tagStrings.jf_DO_START_TAG);
                    }
                    if ((!self.changePassword_0())) {
                        self.jf_pageContext.getOut_0().print_1('Password Change Attempt Failed.<p>');
                        return self.jsget_EVAL_BODY_INCLUDE;
                    } else {
                        self.jf_pageContext.getOut_0().print_1('Password Changed Successfully.<p>');
                        return self.jsget_SKIP_BODY;
                    }
                } elsif (($!jf_command.compareTo_1(JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSessionData').jsget_INVALIDATESESSION) == 0)) {
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                        $!jf_logUtil.putF_3('INVALIDATESESSION', self, self.jf_tagStrings.jf_DO_START_TAG);
                    }
                    return self.invalidateSession_0();
                } else {
                    if (self.isSessionOld_0()) {
                        if (self.processInvalidation_0()) {
                            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                                $!jf_logUtil.putF_3('Processing Invalidation', self, self.jf_tagStrings.jf_DO_START_TAG);
                            }
                            self.jf_pageContext.getOut_0().print_1('Please login again.<p>');
                            if (($!jf_command.compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_PROCESSBODYIFAUTHENTICATED) == 0)) {
                                return JR.c('javax::servlet::jsp::tagext::TagSupport').jsget_SKIP_BODY;
                            } else {
                                return JR.c('javax::servlet::jsp::tagext::TagSupport').jsget_EVAL_BODY_INCLUDE;
                            }
                        } else {
                            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                                $!jf_logUtil.putF_3('Preparing session for invalidation', self, self.jf_tagStrings.jf_DO_START_TAG);
                            }
                            if (($!jf_command.compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_PROCESSBODYIFAUTHENTICATED) == 0)) {
                                return JR.c('javax::servlet::jsp::tagext::TagSupport').jsget_SKIP_BODY;
                            } else {
                                return JR.c('javax::servlet::jsp::tagext::TagSupport').jsget_EVAL_BODY_INCLUDE;
                            }
                        }
                    }
                    if (((((((!($!jf_userName).defined) || ($!jf_userName.compareTo_1($stringUtil.jf_EMPTY_STRING) == 0))) && (((!($!jf_password).defined) || ($!jf_password.compareTo_1($stringUtil.jf_EMPTY_STRING) == 0)))) && (($!jf_roles).defined)) && self.isAuthenticationSessionValid_0())) {
                        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                            $!jf_logUtil.putF_3('Authenticated session is valid', self, self.jf_tagStrings.jf_DO_START_TAG);
                        }
                        if (($!jf_command.compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_PROCESSBODYIFAUTHENTICATED) == 0)) {
                            return JR.c('javax::servlet::jsp::tagext::TagSupport').jsget_EVAL_BODY_INCLUDE;
                        } else {
                            return JR.c('javax::servlet::jsp::tagext::TagSupport').jsget_SKIP_BODY;
                        }
                    }
                    if ((((($!jf_userName).defined) && (($!jf_password).defined)) && self.processIfNewLogin_0())) {
                        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                            $!jf_logUtil.putF_3('Processing new login.', self, self.jf_tagStrings.jf_DO_START_TAG);
                        }
                        if (self.isRoleValid_0()) {
                            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                                $!jf_logUtil.putF_3('Role is valid - Processing new login', self, self.jf_tagStrings.jf_DO_START_TAG);
                            }
                            self.jf_pageContext.getOut_0().print_1(self.validRole_0());
                            if (($!jf_command.compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_PROCESSBODYIFAUTHENTICATED) == 0)) {
                                return self.jsget_EVAL_BODY_INCLUDE;
                            } else {
                                return self.jsget_SKIP_BODY;
                            }
                        } else {
                            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                                $!jf_logUtil.putF_3('Role is not valid - Processing new login', self, self.jf_tagStrings.jf_DO_START_TAG);
                            }
                            self.jf_pageContext.getOut_0().print_1(self.invalidRole_0());
                            if (($!jf_command.compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_PROCESSBODYIFAUTHENTICATED) == 0)) {
                                return self.jsget_SKIP_BODY;
                            } else {
                                return self.jsget_EVAL_BODY_INCLUDE;
                            }
                        }
                    } else {
                        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                            $!jf_logUtil.putF_3('Invalid Login', self, self.jf_tagStrings.jf_DO_START_TAG);
                        }
                        if (((((($!jf_userName).defined) && ($!jf_userName.compareTo_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING) != 0)) && (($!jf_password).defined)) && ($!jf_password.compareTo_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING) != 0))) {
                            self.jf_pageContext.getOut_0().print_1('Sorry your username and/or password is invalid.<p>');
                        }
                    }
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                        $stringBuffer.append_1('Major authentication error - userName: ');
                        $stringBuffer.append_1($!jf_userName);
                        $stringBuffer.append_1(' Password: ');
                        $stringBuffer.append_1($!jf_password);
                        $stringBuffer.append_1(' Command: ');
                        $stringBuffer.append_1($!jf_command);
                        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, self.jf_tagStrings.jf_DO_START_TAG);
                    }
                    if (($!jf_command.compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_PROCESSBODYIFAUTHENTICATED) == 0)) {
                        return JR.c('javax::servlet::jsp::tagext::TagSupport').jsget_SKIP_BODY;
                    } else {
                        return JR.c('javax::servlet::jsp::tagext::TagSupport').jsget_EVAL_BODY_INCLUDE;
                    }
                }
            }
            return self.jsget_SKIP_BODY;
            CATCH { default {
                my $jcaughtN78030 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78030, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN78030;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN78030, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78030;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN78030);
                }
            } }
        }
    }
}


JR.register('admin::tags::FileAuthenticationTag', admin::tags::FileAuthenticationTag);

