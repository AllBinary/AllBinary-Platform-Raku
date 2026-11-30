# Generated Code Do Not Modify
# package org.allbinary.business.installer
use v6.d;
need JR;
need java::lang::Object;
my $jci_Initializer;
my $jsf_Initializer__MAXDB = 30;
my $jsf_Initializer__MAX = 16;
my $jsf_Initializer__MIN = 4;
my $jsf_Initializer__MINPASSWORD = 0;

class org::allbinary::business::installer::Initializer is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_userJdbcDriver is rw = Any;
    has $.jf_userName is rw = Any;
    has $.jf_userUserName is rw = Any;
    has $.jf_userPassword is rw = Any;
    has $.jf_userSchema is rw = Any;
    has $.jf_userServer is rw = Any;
    has $.jf_userPort is rw = Any;
    has $.jf_historyJdbcDriver is rw = Any;
    has $.jf_historyName is rw = Any;
    has $.jf_historyUserName is rw = Any;
    has $.jf_historyPassword is rw = Any;
    has $.jf_historySchema is rw = Any;
    has $.jf_historyServer is rw = Any;
    has $.jf_historyPort is rw = Any;
    has $.jf_logJdbcDriver is rw = Any;
    has $.jf_logName is rw = Any;
    has $.jf_logUserName is rw = Any;
    has $.jf_logPassword is rw = Any;
    has $.jf_logSchema is rw = Any;
    has $.jf_logServer is rw = Any;
    has $.jf_logPort is rw = Any;
    has $.jf_inventoryJdbcDriver is rw = Any;
    has $.jf_inventoryName is rw = Any;
    has $.jf_inventoryUserName is rw = Any;
    has $.jf_inventoryPassword is rw = Any;
    has $.jf_inventorySchema is rw = Any;
    has $.jf_inventoryServer is rw = Any;
    has $.jf_inventoryPort is rw = Any;
    has $.jf_staticPagesJdbcDriver is rw = Any;
    has $.jf_staticPagesName is rw = Any;
    has $.jf_staticPagesUserName is rw = Any;
    has $.jf_staticPagesPassword is rw = Any;
    has $.jf_staticPagesSchema is rw = Any;
    has $.jf_staticPagesServer is rw = Any;
    has $.jf_staticPagesPort is rw = Any;

    submethod TWEAK() { $jci_Initializer or org::allbinary::business::installer::Initializer.jclinit; }

    method jclinit() {
        return if $jci_Initializer;
        $jci_Initializer = True;
    }
    method jsget_MAXDB() is rw { $jci_Initializer or org::allbinary::business::installer::Initializer.jclinit; $jsf_Initializer__MAXDB }
    method jsget_MAX() is rw { $jci_Initializer or org::allbinary::business::installer::Initializer.jclinit; $jsf_Initializer__MAX }
    method jsget_MIN() is rw { $jci_Initializer or org::allbinary::business::installer::Initializer.jclinit; $jsf_Initializer__MIN }
    method jsget_MINPASSWORD() is rw { $jci_Initializer or org::allbinary::business::installer::Initializer.jclinit; $jsf_Initializer__MINPASSWORD }

    method initFields_Initializer() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    multi method jinit_Initializer_1($map is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::Map')) }) {
        self.jinit_Object_0();
        self.initFields_Initializer();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        my $keys = $map.keySet_0();
        my $keyArray = $keys.toArray_0();
        my $size = $keyArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $key = $keyArray[$index];
            my $values = $map.get_1($key);
            $hashMap.put_2(JR.newString($key), JR.newString($values[0]));
            $stringBuffer.delete_2(0, $stringBuffer.length_0());
            $stringBuffer.append_1('key: ');
            $stringBuffer.append_1($key);
            $stringBuffer.append_1(' Value: ');
            $stringBuffer.append_1($values[0]);
            $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'getFormData()');
        }
        }
        self.getFormData_1($hashMap);
        self;
    }
    multi method jinit_Initializer_1($initHashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        self.jinit_Object_0();
        self.initFields_Initializer();
        self.getFormData_1($initHashMap);
        self;
    }
    method getFormData_1($hashMap is copy) {
        {
            my $initializerData = JR.c('org::allbinary::business::installer::InitializerData').getInstance_0();
            $!jf_userJdbcDriver = $hashMap.get_1($initializerData.jf_CUSTOMERJDBCDRIVER);
            $!jf_userName = $hashMap.get_1($initializerData.jf_CUSTOMERNAME);
            $!jf_userUserName = $hashMap.get_1($initializerData.jf_CUSTOMERUSERNAME);
            $!jf_userPassword = $hashMap.get_1($initializerData.jf_CUSTOMERPASSWORD);
            $!jf_userSchema = $hashMap.get_1($initializerData.jf_CUSTOMERSCHEMA);
            $!jf_userServer = $hashMap.get_1($initializerData.jf_CUSTOMERSERVER);
            $!jf_userPort = $hashMap.get_1($initializerData.jf_CUSTOMERPORT);
            $!jf_historyJdbcDriver = $hashMap.get_1($initializerData.jf_HISTORYJDBCDRIVER);
            $!jf_historyName = $hashMap.get_1($initializerData.jf_HISTORYNAME);
            $!jf_historyUserName = $hashMap.get_1($initializerData.jf_HISTORYUSERNAME);
            $!jf_historyPassword = $hashMap.get_1($initializerData.jf_HISTORYPASSWORD);
            $!jf_historySchema = $hashMap.get_1($initializerData.jf_HISTORYSCHEMA);
            $!jf_historyServer = $hashMap.get_1($initializerData.jf_HISTORYSERVER);
            $!jf_historyPort = $hashMap.get_1($initializerData.jf_HISTORYPORT);
            $!jf_logJdbcDriver = $hashMap.get_1($initializerData.jf_LOGJDBCDRIVER);
            $!jf_logName = $hashMap.get_1($initializerData.jf_LOGNAME);
            $!jf_logUserName = $hashMap.get_1($initializerData.jf_LOGUSERNAME);
            $!jf_logPassword = $hashMap.get_1($initializerData.jf_LOGPASSWORD);
            $!jf_logSchema = $hashMap.get_1($initializerData.jf_LOGSCHEMA);
            $!jf_logServer = $hashMap.get_1($initializerData.jf_LOGSERVER);
            $!jf_logPort = $hashMap.get_1($initializerData.jf_LOGPORT);
            $!jf_inventoryJdbcDriver = $hashMap.get_1($initializerData.jf_INVENTORYJDBCDRIVER);
            $!jf_inventoryName = $hashMap.get_1($initializerData.jf_INVENTORYNAME);
            $!jf_inventoryUserName = $hashMap.get_1($initializerData.jf_INVENTORYUSERNAME);
            $!jf_inventoryPassword = $hashMap.get_1($initializerData.jf_INVENTORYPASSWORD);
            $!jf_inventorySchema = $hashMap.get_1($initializerData.jf_INVENTORYSCHEMA);
            $!jf_inventoryServer = $hashMap.get_1($initializerData.jf_INVENTORYSERVER);
            $!jf_inventoryPort = $hashMap.get_1($initializerData.jf_INVENTORYPORT);
            $!jf_staticPagesJdbcDriver = $hashMap.get_1($initializerData.jf_STATICPAGESJDBCDRIVER);
            $!jf_staticPagesName = $hashMap.get_1($initializerData.jf_STATICPAGESNAME);
            $!jf_staticPagesUserName = $hashMap.get_1($initializerData.jf_STATICPAGESUSERNAME);
            $!jf_staticPagesPassword = $hashMap.get_1($initializerData.jf_STATICPAGESPASSWORD);
            $!jf_staticPagesSchema = $hashMap.get_1($initializerData.jf_STATICPAGESSCHEMA);
            $!jf_staticPagesServer = $hashMap.get_1($initializerData.jf_STATICPAGESSERVER);
            $!jf_staticPagesPort = $hashMap.get_1($initializerData.jf_STATICPAGESPORT);
            CATCH { default {
                my $jcaughtN73526 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73526, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73526;
            $!jf_logUtil.put_4('Unable to get form data', self, 'getFormData()', $e);
                } else {
                    JR.throw($jcaughtN73526);
                }
            } }
        }
    }
    method isJdbcDriverValid_1($jdbcDriverClassPathString is copy) {
        {
            JR.c('java::lang::Class').forName_1($jdbcDriverClassPathString).newInstance_0();
            return True;
            CATCH { default {
                my $jcaughtN76046 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76046, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76046;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRELOADERERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN76046);
                }
            } }
        }
    }
    method isValid_0() {
        my $isValid = True;
        if ((!self.isJdbcDriverValid_1($!jf_userJdbcDriver))) {
            $isValid = False;
        }
        my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
        if ((!$stringValidationUtil.isValidRequired_3($!jf_userName, $jsf_Initializer__MIN, $jsf_Initializer__MAXDB))) {
            $isValid = False;
        }
        if ((!$stringValidationUtil.isValidRequired_3($!jf_userUserName, $jsf_Initializer__MIN, $jsf_Initializer__MAX))) {
            $isValid = False;
        }
        if ((!$stringValidationUtil.isValidNotRequired_3($!jf_userPassword, $jsf_Initializer__MINPASSWORD, $jsf_Initializer__MAX))) {
            $isValid = False;
        }
        if ((!self.isJdbcDriverValid_1($!jf_historyJdbcDriver))) {
            $isValid = False;
        }
        if ((!$stringValidationUtil.isValidRequired_3($!jf_historyName, $jsf_Initializer__MIN, $jsf_Initializer__MAXDB))) {
            $isValid = False;
        }
        if ((!$stringValidationUtil.isValidRequired_3($!jf_historyUserName, $jsf_Initializer__MIN, $jsf_Initializer__MAX))) {
            $isValid = False;
        }
        if ((!$stringValidationUtil.isValidNotRequired_3($!jf_historyPassword, $jsf_Initializer__MINPASSWORD, $jsf_Initializer__MAX))) {
            $isValid = False;
        }
        if ((!self.isJdbcDriverValid_1($!jf_logJdbcDriver))) {
            $isValid = False;
        }
        if ((!$stringValidationUtil.isValidRequired_3($!jf_logName, $jsf_Initializer__MIN, $jsf_Initializer__MAXDB))) {
            $isValid = False;
        }
        if ((!$stringValidationUtil.isValidRequired_3($!jf_logUserName, $jsf_Initializer__MIN, $jsf_Initializer__MAX))) {
            $isValid = False;
        }
        if ((!$stringValidationUtil.isValidNotRequired_3($!jf_logPassword, $jsf_Initializer__MINPASSWORD, $jsf_Initializer__MAX))) {
            $isValid = False;
        }
        if ((!self.isJdbcDriverValid_1($!jf_inventoryJdbcDriver))) {
            $isValid = False;
        }
        if ((!$stringValidationUtil.isValidRequired_3($!jf_inventoryName, $jsf_Initializer__MIN, $jsf_Initializer__MAXDB))) {
            $isValid = False;
        }
        if ((!$stringValidationUtil.isValidRequired_3($!jf_inventoryUserName, $jsf_Initializer__MIN, $jsf_Initializer__MAX))) {
            $isValid = False;
        }
        if ((!$stringValidationUtil.isValidNotRequired_3($!jf_inventoryPassword, $jsf_Initializer__MINPASSWORD, $jsf_Initializer__MAX))) {
            $isValid = False;
        }
        if ((!self.isJdbcDriverValid_1($!jf_staticPagesJdbcDriver))) {
            $isValid = False;
        }
        if ((!$stringValidationUtil.isValidRequired_3($!jf_staticPagesName, $jsf_Initializer__MIN, $jsf_Initializer__MAXDB))) {
            $isValid = False;
        }
        if ((!$stringValidationUtil.isValidRequired_3($!jf_staticPagesUserName, $jsf_Initializer__MIN, $jsf_Initializer__MAX))) {
            $isValid = False;
        }
        if ((!$stringValidationUtil.isValidNotRequired_3($!jf_staticPagesPassword, $jsf_Initializer__MINPASSWORD, $jsf_Initializer__MAX))) {
            $isValid = False;
        }
        return $isValid;
    }
    method getJdbcDriverValidationInfo_1($jdbcDriver is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('The JDBC driver (');
        $stringBuffer.append_1($jdbcDriver);
        $stringBuffer.append_1(') you have provided is not valid.<br/>');
        return $stringBuffer.toString_0();
    }
    method getJdbcDriverSolutionInfo_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>');
        $stringBuffer.append_1('1. A JDBC driver you specified is not in your classpath.<br/>');
        $stringBuffer.append_1('Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>');
        $stringBuffer.append_1('Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>');
        $stringBuffer.append_1('Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>');
        $stringBuffer.append_1('2. The JDBC driver you specified does not exit.<br/>');
        $stringBuffer.append_1('Solution: Get a JDBC driver. <br/>');
        $stringBuffer.append_1('3. The JDBC driver you specified is not valid.<br/>');
        $stringBuffer.append_1('Solution: Use a valid JDBC driver.<p/>');
        return $stringBuffer.toString_0();
    }
    method getInvalidInfo_0() {
        my $isJdbcDriversValid = True;
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        if ((!self.isJdbcDriverValid_1($!jf_userJdbcDriver))) {
            $isJdbcDriversValid = False;
            $stringBuffer.append_1(self.getJdbcDriverValidationInfo_1($!jf_userJdbcDriver));
        }
        my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
        if ((!$stringValidationUtil.isValidRequired_3($!jf_userName, $jsf_Initializer__MIN, $jsf_Initializer__MAXDB))) {
            $stringBuffer.append_1((JR.s((JR.s((JR.s((JR.s('User db name should be < ') ~ JR.str($jsf_Initializer__MAXDB))) ~ JR.s(' and > '))) ~ JR.str($jsf_Initializer__MIN))) ~ JR.s(' characters in length.<br />')));
        }
        if ((!$stringValidationUtil.isValidRequired_3($!jf_userUserName, $jsf_Initializer__MIN, $jsf_Initializer__MAX))) {
            $stringBuffer.append_1((JR.s((JR.s((JR.s((JR.s('User db username should be < ') ~ JR.str($jsf_Initializer__MAX))) ~ JR.s(' and > '))) ~ JR.str($jsf_Initializer__MIN))) ~ JR.s(' characters in length.<br />')));
        }
        if ((!$stringValidationUtil.isValidNotRequired_3($!jf_userPassword, $jsf_Initializer__MINPASSWORD, $jsf_Initializer__MAX))) {
            $stringBuffer.append_1((JR.s((JR.s((JR.s((JR.s('User DB password should be < ') ~ JR.str($jsf_Initializer__MAX))) ~ JR.s(' and > '))) ~ JR.str($jsf_Initializer__MINPASSWORD))) ~ JR.s(' characters in length.<br />')));
        }
        if ((!self.isJdbcDriverValid_1($!jf_historyJdbcDriver))) {
            $isJdbcDriversValid = False;
            $stringBuffer.append_1(self.getJdbcDriverValidationInfo_1($!jf_historyJdbcDriver));
        }
        if ((!$stringValidationUtil.isValidRequired_3($!jf_historyName, $jsf_Initializer__MIN, $jsf_Initializer__MAXDB))) {
            $stringBuffer.append_1((JR.s((JR.s((JR.s((JR.s('History db should be < ') ~ JR.str($jsf_Initializer__MAXDB))) ~ JR.s(' and > '))) ~ JR.str($jsf_Initializer__MIN))) ~ JR.s(' characters in length.<br />')));
        }
        if ((!$stringValidationUtil.isValidRequired_3($!jf_historyUserName, $jsf_Initializer__MIN, $jsf_Initializer__MAX))) {
            $stringBuffer.append_1((JR.s((JR.s((JR.s((JR.s('History db username should be < ') ~ JR.str($jsf_Initializer__MAX))) ~ JR.s(' and > '))) ~ JR.str($jsf_Initializer__MIN))) ~ JR.s(' characters in length.<br />')));
        }
        if ((!$stringValidationUtil.isValidNotRequired_3($!jf_historyPassword, $jsf_Initializer__MINPASSWORD, $jsf_Initializer__MAX))) {
            $stringBuffer.append_1((JR.s((JR.s((JR.s((JR.s('History db password should be < ') ~ JR.str($jsf_Initializer__MAX))) ~ JR.s(' and > '))) ~ JR.str($jsf_Initializer__MINPASSWORD))) ~ JR.s(' characters in length.<br />')));
        }
        if ((!self.isJdbcDriverValid_1($!jf_logJdbcDriver))) {
            $isJdbcDriversValid = False;
            $stringBuffer.append_1(self.getJdbcDriverValidationInfo_1($!jf_logJdbcDriver));
        }
        if ((!$stringValidationUtil.isValidRequired_3($!jf_logName, $jsf_Initializer__MIN, $jsf_Initializer__MAXDB))) {
            $stringBuffer.append_1((JR.s((JR.s((JR.s((JR.s('Log db should be < ') ~ JR.str($jsf_Initializer__MAXDB))) ~ JR.s(' and > '))) ~ JR.str($jsf_Initializer__MIN))) ~ JR.s(' characters in length.<br />')));
        }
        if ((!$stringValidationUtil.isValidRequired_3($!jf_logUserName, $jsf_Initializer__MIN, $jsf_Initializer__MAX))) {
            $stringBuffer.append_1((JR.s((JR.s((JR.s((JR.s('Log db username should be < ') ~ JR.str($jsf_Initializer__MAX))) ~ JR.s(' and > '))) ~ JR.str($jsf_Initializer__MIN))) ~ JR.s(' characters in length.<br />')));
        }
        if ((!$stringValidationUtil.isValidNotRequired_3($!jf_logPassword, $jsf_Initializer__MINPASSWORD, $jsf_Initializer__MAX))) {
            $stringBuffer.append_1((JR.s((JR.s((JR.s((JR.s('Log db password should be < ') ~ JR.str($jsf_Initializer__MAX))) ~ JR.s(' and > '))) ~ JR.str($jsf_Initializer__MINPASSWORD))) ~ JR.s(' characters in length.<br />')));
        }
        if ((!self.isJdbcDriverValid_1($!jf_inventoryJdbcDriver))) {
            $isJdbcDriversValid = False;
            $stringBuffer.append_1(self.getJdbcDriverValidationInfo_1($!jf_inventoryJdbcDriver));
        }
        if ((!$stringValidationUtil.isValidRequired_3($!jf_inventoryName, $jsf_Initializer__MIN, $jsf_Initializer__MAXDB))) {
            $stringBuffer.append_1((JR.s((JR.s((JR.s((JR.s('Inventory db should be < ') ~ JR.str($jsf_Initializer__MAXDB))) ~ JR.s(' and > '))) ~ JR.str($jsf_Initializer__MIN))) ~ JR.s(' characters in length.<br />')));
        }
        if ((!$stringValidationUtil.isValidRequired_3($!jf_inventoryUserName, $jsf_Initializer__MIN, $jsf_Initializer__MAX))) {
            $stringBuffer.append_1((JR.s((JR.s((JR.s((JR.s('Inventory db username should be < ') ~ JR.str($jsf_Initializer__MAX))) ~ JR.s(' and > '))) ~ JR.str($jsf_Initializer__MIN))) ~ JR.s(' characters in length.<br />')));
        }
        if ((!$stringValidationUtil.isValidNotRequired_3($!jf_inventoryPassword, $jsf_Initializer__MINPASSWORD, $jsf_Initializer__MAX))) {
            $stringBuffer.append_1((JR.s((JR.s((JR.s((JR.s('Inventory DB password should be < ') ~ JR.str($jsf_Initializer__MAX))) ~ JR.s(' and > '))) ~ JR.str($jsf_Initializer__MINPASSWORD))) ~ JR.s(' characters in length.<br />')));
        }
        if ((!self.isJdbcDriverValid_1($!jf_staticPagesJdbcDriver))) {
            $isJdbcDriversValid = False;
            $stringBuffer.append_1(self.getJdbcDriverValidationInfo_1($!jf_staticPagesJdbcDriver));
        }
        if ((!$stringValidationUtil.isValidRequired_3($!jf_staticPagesName, $jsf_Initializer__MIN, $jsf_Initializer__MAXDB))) {
            $stringBuffer.append_1((JR.s((JR.s((JR.s((JR.s('Static Pages db should be < ') ~ JR.str($jsf_Initializer__MAXDB))) ~ JR.s(' and > '))) ~ JR.str($jsf_Initializer__MIN))) ~ JR.s(' characters in length.<br />')));
        }
        if ((!$stringValidationUtil.isValidRequired_3($!jf_staticPagesUserName, $jsf_Initializer__MIN, $jsf_Initializer__MAX))) {
            $stringBuffer.append_1((JR.s((JR.s((JR.s((JR.s('Static Pages db username should be < ') ~ JR.str($jsf_Initializer__MAX))) ~ JR.s(' and > '))) ~ JR.str($jsf_Initializer__MIN))) ~ JR.s(' characters in length.<br />')));
        }
        if ((!$stringValidationUtil.isValidNotRequired_3($!jf_staticPagesPassword, $jsf_Initializer__MINPASSWORD, $jsf_Initializer__MAX))) {
            $stringBuffer.append_1((JR.s((JR.s((JR.s((JR.s('Static Pages DB password should be < ') ~ JR.str($jsf_Initializer__MAX))) ~ JR.s(' and > '))) ~ JR.str($jsf_Initializer__MINPASSWORD))) ~ JR.s(' characters in length.<br />')));
        }
        if ((!$isJdbcDriversValid)) {
            $stringBuffer.append_1(self.getJdbcDriverSolutionInfo_0());
        }
        return $stringBuffer.toString_0();
    }
    method set_0() {
        $!jf_logUtil.putF_3('Creating DB connection files', self, 'set()');
        my $userDbInitInfo = JR.c('org::allbinary::business::init::db::UserDbInitInfo').new.jinit_UserDbInitInfo_1(False);
        $userDbInitInfo.setJdbcDriver_1($!jf_userJdbcDriver);
        $userDbInitInfo.setName_1($!jf_userName);
        $userDbInitInfo.setUserName_1($!jf_userUserName);
        $userDbInitInfo.setPassword_1($!jf_userPassword);
        $userDbInitInfo.setSchema_1($!jf_userSchema);
        $userDbInitInfo.setServer_1($!jf_userServer);
        $userDbInitInfo.setPort_1($!jf_userPort);
        $userDbInitInfo.setHasRead_1(True);
        $userDbInitInfo.write_0();
        my $historyDbInitInfo = JR.c('org::allbinary::business::init::db::HistoryDbInitInfo').new.jinit_HistoryDbInitInfo_1(False);
        $historyDbInitInfo.setJdbcDriver_1($!jf_historyJdbcDriver);
        $historyDbInitInfo.setName_1($!jf_historyName);
        $historyDbInitInfo.setUserName_1($!jf_historyUserName);
        $historyDbInitInfo.setPassword_1($!jf_historyPassword);
        $historyDbInitInfo.setSchema_1($!jf_historySchema);
        $historyDbInitInfo.setServer_1($!jf_historyServer);
        $historyDbInitInfo.setPort_1($!jf_historyPort);
        $historyDbInitInfo.setHasRead_1(True);
        $historyDbInitInfo.write_0();
        my $logDbInitInfo = JR.c('org::allbinary::business::init::db::LogDbInitInfo').new.jinit_LogDbInitInfo_1(False);
        $logDbInitInfo.setJdbcDriver_1($!jf_logJdbcDriver);
        $logDbInitInfo.setName_1($!jf_logName);
        $logDbInitInfo.setUserName_1($!jf_logUserName);
        $logDbInitInfo.setPassword_1($!jf_logPassword);
        $logDbInitInfo.setSchema_1($!jf_logSchema);
        $logDbInitInfo.setServer_1($!jf_logServer);
        $logDbInitInfo.setPort_1($!jf_logPort);
        $logDbInitInfo.setHasRead_1(True);
        $logDbInitInfo.write_0();
        my $staticPagesDbInitInfo = JR.c('org::allbinary::business::init::db::StaticPagesDbInitInfo').new.jinit_StaticPagesDbInitInfo_1(False);
        $staticPagesDbInitInfo.setJdbcDriver_1($!jf_staticPagesJdbcDriver);
        $staticPagesDbInitInfo.setName_1($!jf_staticPagesName);
        $staticPagesDbInitInfo.setUserName_1($!jf_staticPagesUserName);
        $staticPagesDbInitInfo.setPassword_1($!jf_staticPagesPassword);
        $staticPagesDbInitInfo.setSchema_1($!jf_staticPagesSchema);
        $staticPagesDbInitInfo.setServer_1($!jf_staticPagesServer);
        $staticPagesDbInitInfo.setPort_1($!jf_staticPagesPort);
        $staticPagesDbInitInfo.setHasRead_1(True);
        $staticPagesDbInitInfo.write_0();
        my $inventoryDbInitInfo = JR.c('org::allbinary::business::init::db::InventoryDbInitInfo').new.jinit_InventoryDbInitInfo_1(False);
        $inventoryDbInitInfo.setJdbcDriver_1($!jf_inventoryJdbcDriver);
        $inventoryDbInitInfo.setName_1($!jf_inventoryName);
        $inventoryDbInitInfo.setUserName_1($!jf_inventoryUserName);
        $inventoryDbInitInfo.setPassword_1($!jf_inventoryPassword);
        $inventoryDbInitInfo.setSchema_1($!jf_inventorySchema);
        $inventoryDbInitInfo.setServer_1($!jf_inventoryServer);
        $inventoryDbInitInfo.setPort_1($!jf_inventoryPort);
        $inventoryDbInitInfo.setHasRead_1(True);
        $inventoryDbInitInfo.write_0();
        $!jf_logUtil.putF_3('Created DB connection files', self, 'set()');
    }
}


JR.register('org::allbinary::business::installer::Initializer', org::allbinary::business::installer::Initializer);

