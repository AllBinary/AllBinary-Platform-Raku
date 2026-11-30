# Generated Code Do Not Modify
# package org.allbinary.business.user.modules
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::UserInterface;
my $jci_User;

class org::allbinary::business::user::modules::User is java::lang::Object does org::allbinary::business::user::UserInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_userName is rw = Any;
    has $.jf_prefixName is rw = Any;
    has $.jf_firstName is rw = Any;
    has $.jf_lastName is rw = Any;
    has $.jf_middleName is rw = Any;
    has $.jf_suffixName is rw = Any;
    has $.jf_company is rw = Any;
    has $.jf_positionAtCompany is rw = Any;
    has $.jf_mainEmail is rw = Any;
    has $.jf_secondaryEmail is rw = Any;
    has $.jf_homePhone is rw = Any;
    has $.jf_cellPhone is rw = Any;
    has $.jf_workPhone is rw = Any;
    has $.jf_otherContact is rw = Any;
    has $.jf_electronicDevice is rw = Any;
    has $.jf_fax is rw = Any;
    has $.jf_role is rw = Any;
    has $.jf_encryption is rw = Any;
    has $.jf_secret is rw = Any;
    has $.jf_password is rw = Any;
    has $.jf_enable is rw = Any;
    has $.jf_permissions is rw = Any;
    has $.jf_userConfigurationInterface is rw = Any;

    submethod TWEAK() { $jci_User or org::allbinary::business::user::modules::User.jclinit; }

    method jclinit() {
        return if $jci_User;
        $jci_User = True;
    }

    method initFields_User() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_User_0() {
        self.jinit_Object_0();
        self.initFields_User();
        $!jf_userConfigurationInterface = JR.c('org::allbinary::business::user::modules::configuration::UserConfigurationInterfaceFactory').getInstance_0();
        $!jf_password = JR.c('org::allbinary::business::user::password::Password').new.jinit_Password_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        self;
    }
    multi method jinit_User_1($request is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::http::HttpServletRequest')) }) {
        self.jinit_Object_0();
        self.initFields_User();
        self.getFormData_1(JR.c('org::allbinary::logic::communication::http::request::RequestParams').new.jinit_RequestParams_1($request).toHashMap_0());
        $!jf_userConfigurationInterface = JR.c('org::allbinary::business::user::modules::configuration::UserConfigurationInterfaceFactory').getInstance_1(self.getRole_0());
        self;
    }
    multi method jinit_User_1($userHashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        self.jinit_Object_0();
        self.initFields_User();
        self.getFormData_1($userHashMap);
        $!jf_userConfigurationInterface = JR.c('org::allbinary::business::user::modules::configuration::UserConfigurationInterfaceFactory').getInstance_1(self.getRole_0());
        self;
    }
    method getFormData_1($userHashMap is copy) {
        $!jf_userName = JR.c('org::allbinary::business::user::username::UserName').new.jinit_UserName_1($userHashMap).get_0();
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        my $passwordString = $stringUtil.getNonNull_1($userHashMap.get_1(JR.c('org::allbinary::business::user::UserData').jsget_PASSWORD));
        my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
        if (($stringValidationUtil.isEmpty_1($!jf_userName) && $stringValidationUtil.isEmpty_1($passwordString))) {
            $!jf_userName = $stringUtil.getNonNull_1($userHashMap.get_1(JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSessionData').jsget_REMOVABLEUSERNAME));
            $passwordString = $stringUtil.getNonNull_1($userHashMap.get_1(JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSessionData').jsget_REMOVABLEPASSWORD));
        }
        my $encryption = $stringUtil.getNonNull_1($userHashMap.get_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_ENCRYPTION));
        my $secret = $stringUtil.getNonNull_1($userHashMap.get_1(JR.c('org::allbinary::business::user::UserData').jsget_SECRET));
        $!jf_password = JR.c('org::allbinary::business::user::password::Password').new.jinit_Password_1($passwordString);
        $!jf_prefixName = $stringUtil.getNonNull_1($userHashMap.get_1(JR.c('org::allbinary::business::user::UserData').jsget_PREFIXNAME));
        $!jf_firstName = $stringUtil.getNonNull_1($userHashMap.get_1(JR.c('org::allbinary::business::user::UserData').jsget_FIRSTNAME));
        $!jf_lastName = $stringUtil.getNonNull_1($userHashMap.get_1(JR.c('org::allbinary::business::user::UserData').jsget_LASTNAME));
        $!jf_middleName = $stringUtil.getNonNull_1($userHashMap.get_1(JR.c('org::allbinary::business::user::UserData').jsget_MIDDLENAME));
        $!jf_suffixName = $stringUtil.getNonNull_1($userHashMap.get_1(JR.c('org::allbinary::business::user::UserData').jsget_SUFFIXNAME));
        $!jf_company = $stringUtil.getNonNull_1($userHashMap.get_1(JR.c('org::allbinary::business::user::UserData').jsget_COMPANY));
        $!jf_positionAtCompany = $stringUtil.getNonNull_1($userHashMap.get_1(JR.c('org::allbinary::business::user::UserData').jsget_POSITIONATCOMPANY));
        $!jf_mainEmail = $stringUtil.getNonNull_1($userHashMap.get_1(JR.c('org::allbinary::business::user::UserData').jsget_MAINEMAIL));
        $!jf_secondaryEmail = $stringUtil.getNonNull_1($userHashMap.get_1(JR.c('org::allbinary::business::user::UserData').jsget_SECONDARYEMAIL));
        $!jf_homePhone = $stringUtil.getNonNull_1($userHashMap.get_1(JR.c('org::allbinary::business::user::UserData').jsget_HOMEPHONE));
        $!jf_cellPhone = $stringUtil.getNonNull_1($userHashMap.get_1(JR.c('org::allbinary::business::user::UserData').jsget_CELLPHONE));
        $!jf_workPhone = $stringUtil.getNonNull_1($userHashMap.get_1(JR.c('org::allbinary::business::user::UserData').jsget_WORKPHONE));
        $!jf_otherContact = $stringUtil.getNonNull_1($userHashMap.get_1(JR.c('org::allbinary::business::user::UserData').jsget_OTHERCONTACT));
        $!jf_electronicDevice = $stringUtil.getNonNull_1($userHashMap.get_1(JR.c('org::allbinary::business::user::UserData').jsget_ELECTRONICDEVICE));
        $!jf_fax = $stringUtil.getNonNull_1($userHashMap.get_1(JR.c('org::allbinary::business::user::UserData').jsget_FAX));
        $!jf_role = JR.c('org::allbinary::business::user::role::UserRoleB').getRole_1($userHashMap.get_1(JR.c('org::allbinary::business::user::role::UserRoleData').jsget_NAME.toString_0()));
        $!jf_permissions = $stringUtil.getNonNull_1($userHashMap.get_1(JR.c('org::allbinary::business::user::UserData').jsget_PERMISSIONS));
        if (((!$stringValidationUtil.isEmpty_1($!jf_permissions)) && ($!jf_permissions.compareTo_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME) == 0))) {
            $!jf_permissions = $stringUtil.getNonNull_1($userHashMap.get_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME));
        } elsif ((!($!jf_permissions).defined)) {
            $!jf_permissions = 'No Permissions';
        }
        $!jf_enable = $stringUtil.getNonNull_1($userHashMap.get_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_ENABLE));
    }
    method isValid_0() {
        {
            my $valid = True;
            if ((!JR.c('org::allbinary::business::user::username::UserName').getInstance_0().isValid_1($!jf_userName).booleanValue_0())) {
                $valid = False;
            }
            if ((!$!jf_password.isValid_0().booleanValue_0())) {
                $valid = False;
            }
            my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
            if ((!$stringValidationUtil.isValidRequired_3($!jf_firstName, 1, JR.c('org::allbinary::business::user::UserData').jsget_MAXLEN))) {
                $valid = False;
            }
            if ((!$stringValidationUtil.isValidRequired_3($!jf_lastName, 1, JR.c('org::allbinary::business::user::UserData').jsget_MAXLEN))) {
                $valid = False;
            }
            if (((!$stringValidationUtil.isValidRequired_3($!jf_mainEmail, 1, JR.c('org::allbinary::business::user::UserData').jsget_MAXLEN)) || ($!jf_mainEmail.indexOf_1('@') == JR.i32(-1)))) {
                $valid = False;
            }
            return $valid;
            CATCH { default {
                my $jcaughtN79445 = JR.caught($_);
                if (JR.instanceOf($jcaughtN79445, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN79445;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VALIDATIONERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4('Failed to validate form', self, $commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN79445);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1(JR.c('org::allbinary::business::user::username::UserName').getValidationInfo_1($!jf_userName));
            $stringBuffer.append_1($!jf_password.getValidationInfo_0());
            if ((!$stringValidationUtil.isValidRequired_3($!jf_firstName, 1, JR.c('org::allbinary::business::user::UserData').jsget_MAXLEN))) {
                $stringBuffer.append_1('Please enter a valid First Name.<br />');
            }
            if ((!$stringValidationUtil.isValidRequired_3($!jf_lastName, 1, JR.c('org::allbinary::business::user::UserData').jsget_MAXLEN))) {
                $stringBuffer.append_1('Please enter a valid Last Name.<br />');
            }
            if (((!$stringValidationUtil.isValidRequired_3($!jf_mainEmail, 1, JR.c('org::allbinary::business::user::UserData').jsget_MAXLEN)) || ($!jf_mainEmail.indexOf_1('@') == JR.i32(-1)))) {
                $stringBuffer.append_1('Please enter a valid email address.<br />');
            }
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN80324 = JR.caught($_);
                if (JR.instanceOf($jcaughtN80324, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN80324;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
                } else {
                    JR.throw($jcaughtN80324);
                }
            } }
        }
    }
    method setUserName_1($value is copy) {
        $!jf_userName = $value;
    }
    method setPrefixName_1($value is copy) {
        $!jf_prefixName = $value;
    }
    method setFirstName_1($value is copy) {
        $!jf_firstName = $value;
    }
    method setLastName_1($value is copy) {
        $!jf_lastName = $value;
    }
    method setMiddleName_1($value is copy) {
        $!jf_middleName = $value;
    }
    method setSuffixName_1($value is copy) {
        $!jf_suffixName = $value;
    }
    method setCompany_1($value is copy) {
        $!jf_company = $value;
    }
    method setPositionAtCompany_1($value is copy) {
        $!jf_positionAtCompany = $value;
    }
    method setMainEmail_1($value is copy) {
        $!jf_mainEmail = $value;
    }
    method setSecondaryEmail_1($value is copy) {
        $!jf_secondaryEmail = $value;
    }
    method setHomePhone_1($value is copy) {
        $!jf_homePhone = $value;
    }
    method setCellPhone_1($value is copy) {
        $!jf_cellPhone = $value;
    }
    method setWorkPhone_1($value is copy) {
        $!jf_workPhone = $value;
    }
    method setOtherContact_1($value is copy) {
        $!jf_otherContact = $value;
    }
    method setElectronicContact_1($value is copy) {
        $!jf_electronicDevice = $value;
    }
    method setFax_1($value is copy) {
        $!jf_fax = $value;
    }
    method setRole_1($role is copy) {
        $!jf_role = $role;
    }
    method setPermissions_1($value is copy) {
        $!jf_permissions = $value;
    }
    method setEncryption_1($value is copy) {
        $!jf_encryption = $value;
    }
    method setSecret_1($value is copy) {
        $!jf_secret = $value;
    }
    method setPassword_1($value is copy) {
        $!jf_password.set_1($value);
    }
    method enable_0() {
        self.setEnable_1('Yes');
    }
    method disable_0() {
        self.setEnable_1('No');
    }
    method setEnable_1($enable is copy) {
        $!jf_enable = $enable;
    }
    method getUserName_0() {
        return $!jf_userName;
    }
    method getPrefixName_0() {
        return $!jf_prefixName;
    }
    method getFirstName_0() {
        return $!jf_firstName;
    }
    method getLastName_0() {
        return $!jf_lastName;
    }
    method getMiddleName_0() {
        return $!jf_middleName;
    }
    method getSuffixName_0() {
        return $!jf_suffixName;
    }
    method getCompany_0() {
        return $!jf_company;
    }
    method getPositionAtCompany_0() {
        return $!jf_positionAtCompany;
    }
    method getMainEmail_0() {
        return $!jf_mainEmail;
    }
    method getSecondaryEmail_0() {
        return $!jf_secondaryEmail;
    }
    method getHomePhone_0() {
        return $!jf_homePhone;
    }
    method getCellPhone_0() {
        return $!jf_cellPhone;
    }
    method getWorkPhone_0() {
        return $!jf_workPhone;
    }
    method getOtherContact_0() {
        return $!jf_otherContact;
    }
    method getElectronicContact_0() {
        return $!jf_electronicDevice;
    }
    method getFax_0() {
        return $!jf_fax;
    }
    method getRole_0() {
        return $!jf_role;
    }
    method getPermissions_0() {
        return $!jf_permissions;
    }
    method getEncryption_0() {
        return $!jf_encryption;
    }
    method getSecret_0() {
        return $!jf_secret;
    }
    method getPassword_0() {
        return $!jf_password.get_0();
    }
    method toVector_0() {
        my $values = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $values.add_1($!jf_userName);
        $values.add_1($!jf_prefixName);
        $values.add_1($!jf_firstName);
        $values.add_1($!jf_lastName);
        $values.add_1($!jf_middleName);
        $values.add_1($!jf_suffixName);
        $values.add_1($!jf_company);
        $values.add_1($!jf_positionAtCompany);
        $values.add_1($!jf_mainEmail);
        $values.add_1($!jf_secondaryEmail);
        $values.add_1($!jf_homePhone);
        $values.add_1($!jf_cellPhone);
        $values.add_1($!jf_workPhone);
        $values.add_1($!jf_otherContact);
        $values.add_1($!jf_electronicDevice);
        $values.add_1($!jf_fax);
        $values.add_1(self.getRole_0().toString_0());
        my $userConfigurationDomDocumentMapping = JR.c('org::allbinary::business::user::modules::configuration::UserConfigurationDomDocumentMapping').new.jinit_UserConfigurationDomDocumentMapping_1(self.getUserConfigurationInterface_0());
        $values.add_1($userConfigurationDomDocumentMapping.toDomDocumentString_0());
        $values.add_1($!jf_permissions);
        $values.addAllList_1($!jf_password.toVector_1($!jf_secret));
        $values.add_1($!jf_enable);
        my $calendar = JR.c('java::util::Calendar').getInstance_0();
        my $time = JR.newString($calendar.getTimeInMillis_0().toString_0());
        $values.add_1($time);
        $values.add_1($time);
        return $values;
    }
    method toHashMap_0() {
        my $values = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $values.put_2(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME, $!jf_userName);
        $values.put_2(JR.c('org::allbinary::business::user::UserData').jsget_PREFIXNAME, $!jf_prefixName);
        $values.put_2(JR.c('org::allbinary::business::user::UserData').jsget_FIRSTNAME, $!jf_firstName);
        $values.put_2(JR.c('org::allbinary::business::user::UserData').jsget_LASTNAME, $!jf_lastName);
        $values.put_2(JR.c('org::allbinary::business::user::UserData').jsget_MIDDLENAME, $!jf_middleName);
        $values.put_2(JR.c('org::allbinary::business::user::UserData').jsget_SUFFIXNAME, $!jf_suffixName);
        $values.put_2(JR.c('org::allbinary::business::user::UserData').jsget_COMPANY, $!jf_company);
        $values.put_2(JR.c('org::allbinary::business::user::UserData').jsget_POSITIONATCOMPANY, $!jf_positionAtCompany);
        $values.put_2(JR.c('org::allbinary::business::user::UserData').jsget_MAINEMAIL, $!jf_mainEmail);
        $values.put_2(JR.c('org::allbinary::business::user::UserData').jsget_SECONDARYEMAIL, $!jf_secondaryEmail);
        $values.put_2(JR.c('org::allbinary::business::user::UserData').jsget_HOMEPHONE, $!jf_homePhone);
        $values.put_2(JR.c('org::allbinary::business::user::UserData').jsget_CELLPHONE, $!jf_cellPhone);
        $values.put_2(JR.c('org::allbinary::business::user::UserData').jsget_WORKPHONE, $!jf_workPhone);
        $values.put_2(JR.c('org::allbinary::business::user::UserData').jsget_OTHERCONTACT, $!jf_otherContact);
        $values.put_2(JR.c('org::allbinary::business::user::UserData').jsget_ELECTRONICDEVICE, $!jf_electronicDevice);
        $values.put_2(JR.c('org::allbinary::business::user::UserData').jsget_FAX, $!jf_fax);
        if (((self.getRole_0()).defined)) {
            $values.put_2(JR.c('org::allbinary::business::user::role::UserRoleData').jsget_NAME.toString_0(), self.getRole_0().toString_0());
        }
        my $userConfigurationDomDocumentMapping = JR.c('org::allbinary::business::user::modules::configuration::UserConfigurationDomDocumentMapping').new.jinit_UserConfigurationDomDocumentMapping_1(self.getUserConfigurationInterface_0());
        $values.put_2(JR.c('org::allbinary::business::user::UserData').jsget_CONFIGURATION, $userConfigurationDomDocumentMapping.toDomDocumentString_0());
        $values.put_2(JR.c('org::allbinary::business::user::UserData').jsget_PERMISSIONS, $!jf_permissions);
        $values.putAll_1($!jf_password.toHashMap_1($!jf_secret));
        $values.put_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_ENABLE, $!jf_enable);
        my $calendar = JR.c('java::util::Calendar').getInstance_0();
        my $time = JR.newString($calendar.getTimeInMillis_0().toString_0());
        $values.put_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED, $time);
        return $values;
    }
    method toPasswordHashMap_0() {
        return $!jf_password.toHashMap_1($!jf_secret);
    }
    method validateSession_1($weblisketSession is copy) {
        $weblisketSession.setAuthenticated_0();
        $weblisketSession.setRole_1(self.getRole_0());
        $weblisketSession.setUserName_1(self.getUserName_0());
    }
    method updateSession_1($weblisketSession is copy) {
    }
    method isSessionValid_0() {
        return True;
    }
    method getKey_0() {
        return $!jf_userName;
    }
    method toValidationInfoDoc_0() {
        return Any;
    }
    method toValidationInfoNode_1($document is copy) {
        return Any;
    }
    method getUserConfigurationInterface_0() {
        return $!jf_userConfigurationInterface;
    }
    method setUserConfigurationInterface_1($userConfigurationInterface is copy) {
        $!jf_userConfigurationInterface = $userConfigurationInterface;
    }
}


JR.register('org::allbinary::business::user::modules::User', org::allbinary::business::user::modules::User);

