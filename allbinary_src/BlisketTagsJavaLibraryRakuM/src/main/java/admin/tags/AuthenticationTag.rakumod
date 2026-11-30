# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need tags::CustomTagSupport;
my $jci_AuthenticationTag;

class admin::tags::AuthenticationTag is tags::CustomTagSupport {
    has $.jf_logUtil is rw = Any;
    has $.jf_command is rw = Any;
    has $.jf_userName is rw = Any;
    has $.jf_password is rw = Any;
    has $.jf_newPassword is rw = Any;
    has $.jf_roles is rw = Any;
    has $.jf_propertiesHashMap is rw = Any;

    submethod TWEAK() { $jci_AuthenticationTag or admin::tags::AuthenticationTag.jclinit; }

    method jclinit() {
        return if $jci_AuthenticationTag;
        $jci_AuthenticationTag = True;
        tags::CustomTagSupport.jclinit;
    }

    method initFields_AuthenticationTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_AuthenticationTag_0() {
        self.jinit_CustomTagSupport_0();
        self.initFields_AuthenticationTag();
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        $!jf_userName = $stringUtil.jf_EMPTY_STRING;
        $!jf_password = $stringUtil.jf_EMPTY_STRING;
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
    method changePassword_0() {
        {
            my $anyType = JR.c('admin::taghelpers::AuthenticationRequestHelperFactory').new.jinit_AuthenticationRequestHelperFactory_0().getInstance_2($!jf_propertiesHashMap, self.jf_pageContext);
            my $addressHelperClass = JR.getClass($anyType);
            my $method = $addressHelperClass.getMethod_2('changePassword', Any);
            my $result = $method.invoke_2($anyType, Any);
            return $result.booleanValue_0();
            CATCH { default {
                my $jcaughtN72226 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72226, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN72226;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN72226, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72226;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'changePassword()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN72226);
                }
            } }
        }
    }
    method newPassword_0() {
        {
            my $anyType = JR.c('admin::taghelpers::AuthenticationRequestHelperFactory').new.jinit_AuthenticationRequestHelperFactory_0().getInstance_2($!jf_propertiesHashMap, self.jf_pageContext);
            my $addressHelperClass = JR.getClass($anyType);
            my $method = $addressHelperClass.getMethod_2('newPassword', Any);
            my $result = $method.invoke_2($anyType, Any);
            return $result.booleanValue_0();
            CATCH { default {
                my $jcaughtN72732 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72732, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN72732;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN72732, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72732;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'newPassword()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN72732);
                }
            } }
        }
    }
    method invalidateSession_0() {
        {
            my $anyType = JR.c('admin::taghelpers::AuthenticationHelperFactory').new.jinit_AuthenticationHelperFactory_0().getInstance_2($!jf_propertiesHashMap, self.jf_pageContext);
            my $addressHelperClass = JR.getClass($anyType);
            my $method = $addressHelperClass.getMethod_2('invalidateSession', Any);
            my $resultInteger = $method.invoke_2($anyType, Any);
            return $resultInteger.intValue_0();
            CATCH { default {
                my $jcaughtN73238 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73238, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN73238;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN73238, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73238;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'invalidateSession()', $e);
            }
            return JR.c('javax::servlet::jsp::tagext::TagSupport').jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN73238);
                }
            } }
        }
    }
    method isSessionOld_0() {
        {
            my $anyType = JR.c('admin::taghelpers::AuthenticationHelperFactory').new.jinit_AuthenticationHelperFactory_0().getInstance_2($!jf_propertiesHashMap, self.jf_pageContext);
            my $helperClass = JR.getClass($anyType);
            my $method = $helperClass.getMethod_2('isSessionOld', Any);
            my $resultBoolean = $method.invoke_2($anyType, Any);
            return $resultBoolean.booleanValue_0();
            CATCH { default {
                my $jcaughtN73756 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73756, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN73756;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN73756, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73756;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'isSessionOld()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN73756);
                }
            } }
        }
    }
    method isRoleValid_0() {
        {
            my $anyType = JR.c('admin::taghelpers::AuthenticationRequestHelperFactory').new.jinit_AuthenticationRequestHelperFactory_0().getInstance_2($!jf_propertiesHashMap, self.jf_pageContext);
            my $addressHelperClass = JR.getClass($anyType);
            my $methodParams = [JR.getClass($!jf_userName), JR.getClass($!jf_password), JR.getClass($!jf_roles),];
            my $method = $addressHelperClass.getMethod_2('isRoleValid', $methodParams);
            my $methodArgs = [$!jf_userName, $!jf_password, $!jf_roles,];
            my $resultBoolean = $method.invoke_2($anyType, $methodArgs);
            return $resultBoolean.booleanValue_0();
            CATCH { default {
                my $jcaughtN74262 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74262, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN74262;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN74262, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74262;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'isRoleValid()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN74262);
                }
            } }
        }
    }
    method validRole_0() {
        {
            my $anyType = JR.c('admin::taghelpers::AuthenticationHelperFactory').new.jinit_AuthenticationHelperFactory_0().getInstance_2($!jf_propertiesHashMap, self.jf_pageContext);
            my $addressHelperClass = JR.getClass($anyType);
            my $method = $addressHelperClass.getMethod_2('validRole', Any);
            my $result = $method.invoke_2($anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN74946 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74946, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN74946;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN74946, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74946;
            my $error = 'Failed to set valid role';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'validRole()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN74946);
                }
            } }
        }
    }
    method invalidRole_0() {
        {
            my $anyType = JR.c('admin::taghelpers::AuthenticationHelperFactory').new.jinit_AuthenticationHelperFactory_0().getInstance_2($!jf_propertiesHashMap, self.jf_pageContext);
            my $addressHelperClass = JR.getClass($anyType);
            my $method = $addressHelperClass.getMethod_2('invalidRole', Any);
            my $result = $method.invoke_2($anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN75483 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75483, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN75483;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN75483, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75483;
            my $error = 'Failed to set role invalid';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'invalidRole()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN75483);
                }
            } }
        }
    }
    method isAuthenticationSessionValid_0() {
        {
            my $anyType = JR.c('admin::taghelpers::AuthenticationHelperFactory').new.jinit_AuthenticationHelperFactory_0().getInstance_2($!jf_propertiesHashMap, self.jf_pageContext);
            my $addressHelperClass = JR.getClass($anyType);
            my $methodParams = [JR.getClass($!jf_roles),];
            my $method = $addressHelperClass.getMethod_2('isAuthenticationSessionValid', $methodParams);
            my $methodArgs = [$!jf_roles,];
            my $resultBoolean = $method.invoke_2($anyType, $methodArgs);
            return $resultBoolean.booleanValue_0();
            CATCH { default {
                my $jcaughtN76020 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76020, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN76020;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN76020, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76020;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'isAuthenticationSessionValid()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN76020);
                }
            } }
        }
    }
    method processIfNewLogin_0() {
        {
            my $anyType = JR.c('admin::taghelpers::AuthenticationHelperFactory').new.jinit_AuthenticationHelperFactory_0().getInstance_2($!jf_propertiesHashMap, self.jf_pageContext);
            my $helperClass = JR.getClass($anyType);
            my $methodParams = [JR.getClass($!jf_userName), JR.getClass($!jf_password),];
            my $method = $helperClass.getMethod_2('processIfNewLogin', $methodParams);
            my $methodArgs = [$!jf_userName, $!jf_password,];
            my $resultBoolean = $method.invoke_2($anyType, $methodArgs);
            return $resultBoolean.booleanValue_0();
            CATCH { default {
                my $jcaughtN76644 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76644, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN76644;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN76644, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76644;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'processIfNewLogin()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN76644);
                }
            } }
        }
    }
    method processInvalidation_0() {
        {
            my $anyType = JR.c('admin::taghelpers::AuthenticationHelperFactory').new.jinit_AuthenticationHelperFactory_0().getInstance_2($!jf_propertiesHashMap, self.jf_pageContext);
            my $addressHelperClass = JR.getClass($anyType);
            my $method = $addressHelperClass.getMethod_2('processInvalidation', Any);
            my $resultBoolean = $method.invoke_2($anyType, Any);
            return $resultBoolean.booleanValue_0();
            CATCH { default {
                my $jcaughtN77298 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77298, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN77298;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN77298, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77298;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'isSetToInvalidate()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN77298);
                }
            } }
        }
    }
    method doStartTag_0() {
        {
            my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                my $request = self.jf_pageContext.getRequest_0();
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1(' Request URI: ');
                $stringBuffer.append_1($request.getRequestURI_0());
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, self.jf_tagStrings.jf_DO_START_TAG);
            }
            if ((($!jf_command).defined)) {
                $!jf_propertiesHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
                if (($!jf_command.compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_NEWPASSWORD) == 0)) {
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                        $!jf_logUtil.putF_3('New Password', self, self.jf_tagStrings.jf_DO_START_TAG);
                    }
                    if ((!self.newPassword_0())) {
                        self.jf_pageContext.getOut_0().print_1('New Password Request Failed.<p/>');
                        return self.jsget_EVAL_BODY_INCLUDE;
                    } else {
                        self.jf_pageContext.getOut_0().print_1('New Password Was Sent.<p/>');
                        return self.jsget_SKIP_BODY;
                    }
                } elsif (($!jf_command.compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_CHANGEPASSWORD) == 0)) {
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                        $!jf_logUtil.putF_3('Change Password', self, self.jf_tagStrings.jf_DO_START_TAG);
                    }
                    if ((!self.changePassword_0())) {
                        self.jf_pageContext.getOut_0().print_1('Password Change Attempt Failed.<p/>');
                        return self.jsget_EVAL_BODY_INCLUDE;
                    } else {
                        self.jf_pageContext.getOut_0().print_1('Password Changed Successfully.<p/>');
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
                        if (((((($!jf_userName).defined) && ($!jf_userName.compareTo_1($stringUtil.jf_EMPTY_STRING) != 0)) && (($!jf_password).defined)) && ($!jf_password.compareTo_1($stringUtil.jf_EMPTY_STRING) != 0))) {
                            self.jf_pageContext.getOut_0().print_1('Sorry your username and/or password is invalid.<p/>');
                        }
                    }
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Major authentication error - userName: ').append_1($!jf_userName).append_1(' Password: ').append_1($!jf_password).append_1(' Command: ').append_1($!jf_command).toString_0(), self, self.jf_tagStrings.jf_DO_START_TAG);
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
                my $jcaughtN77804 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77804, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN77804;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN77804, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77804;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN77804);
                }
            } }
        }
    }
}


JR.register('admin::tags::AuthenticationTag', admin::tags::AuthenticationTag);

