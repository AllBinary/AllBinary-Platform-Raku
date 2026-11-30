# Generated Code Do Not Modify
# package org.allbinary.business.installer
use v6.d;
need JR;
need java::lang::Object;
my $jci_InitializerDatabase;
my $jsf_InitializerDatabase__MAXDB = 30;
my $jsf_InitializerDatabase__MAX = 16;
my $jsf_InitializerDatabase__MIN = 4;
my $jsf_InitializerDatabase__MINPASSWORD = 0;

class org::allbinary::business::installer::InitializerDatabase is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_adminDbUserName is rw = Any;
    has $.jf_adminDbPassword is rw = Any;
    has $.jf_adminJdbcDriver is rw = Any;
    has $.jf_adminSchema is rw = Any;
    has $.jf_adminServer is rw = Any;
    has $.jf_adminPort is rw = Any;
    has $.jf_initDb is rw = Any;

    submethod TWEAK() { $jci_InitializerDatabase or org::allbinary::business::installer::InitializerDatabase.jclinit; }

    method jclinit() {
        return if $jci_InitializerDatabase;
        $jci_InitializerDatabase = True;
    }
    method jsget_MAXDB() is rw { $jci_InitializerDatabase or org::allbinary::business::installer::InitializerDatabase.jclinit; $jsf_InitializerDatabase__MAXDB }
    method jsget_MAX() is rw { $jci_InitializerDatabase or org::allbinary::business::installer::InitializerDatabase.jclinit; $jsf_InitializerDatabase__MAX }
    method jsget_MIN() is rw { $jci_InitializerDatabase or org::allbinary::business::installer::InitializerDatabase.jclinit; $jsf_InitializerDatabase__MIN }
    method jsget_MINPASSWORD() is rw { $jci_InitializerDatabase or org::allbinary::business::installer::InitializerDatabase.jclinit; $jsf_InitializerDatabase__MINPASSWORD }

    method initFields_InitializerDatabase() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    multi method jinit_InitializerDatabase_2($abeClientInformation is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::system::security::licensing::AbeClientInformationInterface')) }, $map is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::Map')) }) {
        self.jinit_Object_0();
        self.initFields_InitializerDatabase();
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
        self.getFormData_2($abeClientInformation, $hashMap);
        self;
    }
    multi method jinit_InitializerDatabase_2($abeClientInformation is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::system::security::licensing::AbeClientInformationInterface')) }, $initHashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        self.jinit_Object_0();
        self.initFields_InitializerDatabase();
        self.getFormData_2($abeClientInformation, $initHashMap);
        self;
    }
    method getFormData_2($abeClientInformation is copy, $hashMap is copy) {
        {
            my $initializerData = JR.c('org::allbinary::business::installer::InitializerData').getInstance_0();
            self.setAdminDbUserName_1($hashMap.get_1($initializerData.jf_DBUSER));
            self.setAdminDbPassword_1($hashMap.get_1($initializerData.jf_DBPASSWORD));
            self.setAdminJdbcDriver_1($hashMap.get_1($initializerData.jf_ADMINJDBCDRIVER));
            self.setAdminSchema_1($hashMap.get_1($initializerData.jf_ADMINSCHEMA));
            self.setAdminServer_1($hashMap.get_1($initializerData.jf_ADMINSERVER));
            self.setAdminPort_1($hashMap.get_1($initializerData.jf_ADMINPORT));
            my $dbConnectionInfo = JR.c('org::allbinary::business::init::db::DbConnectionInfo').new.jinit_DbConnectionInfo_0();
            my $adminDbName = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
            $dbConnectionInfo.setJdbcDriver_1(self.getAdminJdbcDriver_0());
            $dbConnectionInfo.setName_1($adminDbName);
            $dbConnectionInfo.setUserName_1(self.getAdminDbUserName_0());
            $dbConnectionInfo.setPassword_1(self.getAdminDbPassword_0());
            $dbConnectionInfo.setSchema_1(self.getAdminSchema_0());
            $dbConnectionInfo.setServer_1(self.getAdminServer_0());
            $dbConnectionInfo.setPort_1(self.getAdminPort_0());
            $!jf_initDb = JR.c('org::allbinary::business::installer::DynamicInitDb').new.jinit_DynamicInitDb_2($abeClientInformation, $dbConnectionInfo);
            CATCH { default {
                my $jcaughtN72627 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72627, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72627;
            $!jf_logUtil.put_4('Unable to get form data', self, 'getFormData()', $e);
                } else {
                    JR.throw($jcaughtN72627);
                }
            } }
        }
    }
    method isJdbcDriverValid_1($jdbcDriverClassPathString is copy) {
        {
            JR.c('java::lang::Class').forName_1($jdbcDriverClassPathString).newInstance_0();
            return True;
            CATCH { default {
                my $jcaughtN73593 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73593, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73593;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRELOADERERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN73593);
                }
            } }
        }
    }
    method isValid_0() {
        my $isValid = True;
        if ((!self.isJdbcDriverValid_1($!jf_adminJdbcDriver))) {
            $isValid = False;
        }
        my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
        if ((!$stringValidationUtil.isValidRequired_3($!jf_adminDbUserName, $jsf_InitializerDatabase__MIN, $jsf_InitializerDatabase__MAX))) {
            $isValid = False;
        }
        if ((!$stringValidationUtil.isValidNotRequired_3($!jf_adminDbPassword, $jsf_InitializerDatabase__MINPASSWORD, $jsf_InitializerDatabase__MAX))) {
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
    method getInvalidInfo_0() {
        my $isValid = True;
        my $isJdbcDriversValid = True;
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        if ((!self.isJdbcDriverValid_1($!jf_adminJdbcDriver))) {
            $isJdbcDriversValid = False;
            $stringBuffer.append_1(self.getJdbcDriverValidationInfo_1(self.getAdminJdbcDriver_0()));
        }
        my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
        if ((!$stringValidationUtil.isValidRequired_3($!jf_adminDbUserName, $jsf_InitializerDatabase__MIN, $jsf_InitializerDatabase__MAX))) {
            $stringBuffer.append_1((JR.s((JR.s((JR.s((JR.s('Admin username should be < ') ~ JR.str($jsf_InitializerDatabase__MAX))) ~ JR.s(' and > '))) ~ JR.str($jsf_InitializerDatabase__MIN))) ~ JR.s(' characters in length.<br />')));
        }
        if ((!$stringValidationUtil.isValidNotRequired_3($!jf_adminDbPassword, $jsf_InitializerDatabase__MINPASSWORD, $jsf_InitializerDatabase__MAX))) {
            $stringBuffer.append_1((JR.s((JR.s((JR.s((JR.s('Admin password should be < ') ~ JR.str($jsf_InitializerDatabase__MAX))) ~ JR.s(' and > '))) ~ JR.str($jsf_InitializerDatabase__MINPASSWORD))) ~ JR.s(' characters in length.<br />')));
        }
        if ((!$isJdbcDriversValid)) {
            $stringBuffer.append_1(JR.c('org::allbinary::business::installer::InitializerData').getInstance_0().getJdbcDriverSolutionInfo_0());
        }
        return $stringBuffer.toString_0();
    }
    method createUsers_0() {
        {
            $!jf_initDb.addUsers_0();
            return True;
            CATCH { default {
                my $jcaughtN75176 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75176, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75176;
            $!jf_logUtil.put_4('Unable to Create Users', self, 'createUsers()', $e);
            return False;
                } else {
                    JR.throw($jcaughtN75176);
                }
            } }
        }
    }
    method createDatabases_0() {
        {
            $!jf_initDb.addDatabases_0();
            return True;
            CATCH { default {
                my $jcaughtN75332 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75332, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75332;
            $!jf_logUtil.put_4('Unable to Create Databases', self, 'createDatabases()', $e);
            return False;
                } else {
                    JR.throw($jcaughtN75332);
                }
            } }
        }
    }
    method createTables_0() {
        {
            $!jf_initDb.addTables_0();
            return True;
            CATCH { default {
                my $jcaughtN75484 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75484, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75484;
            $!jf_logUtil.put_4('Unable to Create Tables', self, 'createTables()', $e);
            return False;
                } else {
                    JR.throw($jcaughtN75484);
                }
            } }
        }
    }
    method getAdminDbUserName_0() {
        return $!jf_adminDbUserName;
    }
    method setAdminDbUserName_1($adminDbUserName is copy) {
        $!jf_adminDbUserName = $adminDbUserName;
    }
    method getAdminDbPassword_0() {
        return $!jf_adminDbPassword;
    }
    method setAdminDbPassword_1($adminDbPassword is copy) {
        $!jf_adminDbPassword = $adminDbPassword;
    }
    method getAdminJdbcDriver_0() {
        return $!jf_adminJdbcDriver;
    }
    method setAdminJdbcDriver_1($adminJdbcDriver is copy) {
        $!jf_adminJdbcDriver = $adminJdbcDriver;
    }
    method getAdminSchema_0() {
        return $!jf_adminSchema;
    }
    method setAdminSchema_1($adminSchema is copy) {
        $!jf_adminSchema = $adminSchema;
    }
    method getAdminServer_0() {
        return $!jf_adminServer;
    }
    method setAdminServer_1($adminServer is copy) {
        $!jf_adminServer = $adminServer;
    }
    method getAdminPort_0() {
        return $!jf_adminPort;
    }
    method setAdminPort_1($adminPort is copy) {
        $!jf_adminPort = $adminPort;
    }
}


JR.register('org::allbinary::business::installer::InitializerDatabase', org::allbinary::business::installer::InitializerDatabase);

