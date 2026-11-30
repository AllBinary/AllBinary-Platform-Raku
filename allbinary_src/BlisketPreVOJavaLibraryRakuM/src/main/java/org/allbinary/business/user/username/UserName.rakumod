# Generated Code Do Not Modify
# package org.allbinary.business.user.username
use v6.d;
need JR;
need java::lang::Object;
my $jci_UserName;
my $jsf_UserName__instance = Any;

class org::allbinary::business::user::username::UserName is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_userName is rw = Any;

    submethod TWEAK() { $jci_UserName or org::allbinary::business::user::username::UserName.jclinit; }

    method jclinit() {
        return if $jci_UserName;
        $jci_UserName = True;
        $jsf_UserName__instance = JR.c('org::allbinary::business::user::username::UserName').new.jinit_UserName_0();
    }
    method jsget_instance() is rw { $jci_UserName or org::allbinary::business::user::username::UserName.jclinit; $jsf_UserName__instance }

    method initFields_UserName() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_UserName or org::allbinary::business::user::username::UserName.jclinit;
        return $jsf_UserName__instance;
    }
    method jinit_UserName_0() {
        self.jinit_Object_0();
        self.initFields_UserName();
        self;
    }
    method jinit_UserName_1($hashMap is copy) {
        self.jinit_Object_0();
        self.initFields_UserName();
        $!jf_userName = $hashMap.get_1(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME);
        self;
    }
    method isValid_0() {
        {
            return self.isValid_1($!jf_userName);
            CATCH { default {
                my $jcaughtN69088 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69088, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69088;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4('Failed to validate form', self, 'isUserNameValid()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN69088);
                }
            } }
        }
    }
    method get_0() {
        return $!jf_userName;
    }
    method isValid_1($aUserName is copy) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        {
            my $booleanFactory = JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0();
            my $valid = $booleanFactory.jf_TRUE;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VALIDATION)) {
                $!jf_logUtil.putF_3((JR.s('UserName: ') ~ JR.s($aUserName)), self, $commonStrings.jf_IS_VALID);
            }
            if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isValidRequired_3($aUserName, 5, JR.c('org::allbinary::business::user::UserData').jsget_MAXLEN))) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VALIDATION)) {
                    $!jf_logUtil.putF_3('UserName is invalid', self, $commonStrings.jf_IS_VALID);
                }
                $valid = $booleanFactory.jf_FALSE;
            }
            return $valid;
            CATCH { default {
                my $jcaughtN69415 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69415, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69415;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4('Failed to validate form', self, $commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN69415);
                }
            } }
        }
    }
    method getValidationInfo_1($aUserName is copy) {
        $jci_UserName or org::allbinary::business::user::username::UserName.jclinit;
        if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isValidRequired_3($aUserName, 5, JR.c('org::allbinary::business::user::UserData').jsget_MAXLEN))) {
            return 'Please enter a User Name with more than 5 characters.<br/>';
        }
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
}


JR.register('org::allbinary::business::user::username::UserName', org::allbinary::business::user::username::UserName);

