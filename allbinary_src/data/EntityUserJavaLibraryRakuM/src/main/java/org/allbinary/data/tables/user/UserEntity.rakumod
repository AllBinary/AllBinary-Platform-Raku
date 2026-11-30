# Generated Code Do Not Modify
# package org.allbinary.data.tables.user
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::sql::AbSqlBean;
need org::allbinary::data::tables::user::UserEntityInterface;
my $jci_UserEntity;

class org::allbinary::data::tables::user::UserEntity is org::allbinary::logic::communication::sql::AbSqlBean does org::allbinary::data::tables::user::UserEntityInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_tableName is rw = Any;
    has $.jf_COMMAND_SUCCESS_FOR_USER is rw = Any;
    has $.jf_PASSWORD_LABEL is rw = Any;
    has $.jf_EQUALS is rw = Any;
    has $.jf_COMMAND_SUCCESS_BUT_LOGIN_FAILED is rw = Any;
    has $.jf_INVALID_PASSWORD_LABEL is rw = Any;
    has $.jf_NOT_EQUAL is rw = Any;
    has $.jf_END_QUOTES is rw = Any;

    submethod TWEAK() { $jci_UserEntity or org::allbinary::data::tables::user::UserEntity.jclinit; }

    method jclinit() {
        return if $jci_UserEntity;
        $jci_UserEntity = True;
        org::allbinary::logic::communication::sql::AbSqlBean.jclinit;
    }

    method initFields_UserEntity() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_tableName = 'user';
        $!jf_COMMAND_SUCCESS_FOR_USER = 'Command Success for user: ';
        $!jf_PASSWORD_LABEL = ' Password: ';
        $!jf_EQUALS = '==';
        $!jf_COMMAND_SUCCESS_BUT_LOGIN_FAILED = 'Command Success but login failed for user: ';
        $!jf_INVALID_PASSWORD_LABEL = " Password: \n\"";
        $!jf_NOT_EQUAL = "\"!=\"";
        $!jf_END_QUOTES = JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_QUOTE;
        self;
    }
    method jinit_UserEntity_0() {
        self.jinit_AbSqlBean_1(JR.c('org::allbinary::business::init::db::UserDbInitInfo').new.jinit_UserDbInitInfo_0());
        self.initFields_UserEntity();
        self.setTableName_1($!jf_tableName);
        self;
    }
    method insert_1($values is copy) {
        {
            self.org::allbinary::logic::communication::sql::AbSqlBean::insert_1($values);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, self.jf_INSERT);
            }
            CATCH { default {
                my $jcaughtN78430 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78430, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78430;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_INSERT, $e);
            }
                } else {
                    JR.throw($jcaughtN78430);
                }
            } }
        }
    }
    method getAdministrators_0() {
        return self.getUsersWithRole_1(JR.c('org::allbinary::business::user::role::UserRoleFactory').getInstance_0().jf_ADMINISTRATOR);
    }
    method getStoreManagers_1($storeFrontInterface is copy) {
        my $keysAndValues = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        my $usersVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $keysAndValues.put_2(JR.c('org::allbinary::business::user::role::UserRoleData').jsget_NAME.toString_0(), JR.c('org::allbinary::business::user::role::UserRoleFactory').getInstance_0().jf_STOREMANAGER.toString_0());
        $keysAndValues.put_2(JR.c('org::allbinary::business::user::UserData').jsget_PERMISSIONS, $storeFrontInterface.getName_0());
        my $usersHashMapVector = self.org::allbinary::logic::communication::sql::AbSqlBean::getRows_1($keysAndValues);
        my $size = $usersHashMapVector.size_0();
        {
            my $i = 0;
            loop (; ($i < $size); JR.inc('INT', $i, 1)) {
            my $userHashMap = $usersHashMapVector.get_1($i);
            if ((($userHashMap).defined)) {
                $usersVector.add_1(JR.c('org::allbinary::business::user::modules::User').new.jinit_User_1($userHashMap));
            }
        }
        }
        return $usersVector;
    }
    method getCustomers_0() {
        return self.getUsersWithRole_1(JR.c('org::allbinary::business::user::role::UserRoleFactory').getInstance_0().jf_CUSTOMER);
    }
    method getUsersWithRole_1($userRole is copy) {
        my $keysAndValues = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        my $usersVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $keysAndValues.put_2(JR.c('org::allbinary::business::user::role::UserRoleData').jsget_NAME.toString_0(), $userRole.toString_0());
        my $usersHashMapVector = self.org::allbinary::logic::communication::sql::AbSqlBean::getRows_1($keysAndValues);
        my $size = $usersHashMapVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $userHashMap = $usersHashMapVector.get_1($index);
            if ((($userHashMap).defined)) {
                $usersVector.add_1(JR.c('org::allbinary::business::user::modules::User').new.jinit_User_1($userHashMap));
            }
        }
        }
        return $usersVector;
    }
    method getUsers_1($storeFrontInterface is copy) {
        my $keysAndValues = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        my $usersVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $keysAndValues.put_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME, $storeFrontInterface.getName_0());
        my $usersHashMapVector = self.org::allbinary::logic::communication::sql::AbSqlBean::getRows_1($keysAndValues);
        my $size = $usersHashMapVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $userHashMap = $usersHashMapVector.get_1($index);
            if ((($userHashMap).defined)) {
                $usersVector.add_1(JR.c('org::allbinary::business::user::modules::User').new.jinit_User_1($userHashMap));
            }
        }
        }
        return $usersVector;
    }
    method getUser_1($userName is copy) {
        my $row = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $row.put_2(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME, $userName);
        my $userHashMap = self.org::allbinary::logic::communication::sql::AbSqlBean::getRow_1($row);
        if ((($userHashMap).defined)) {
            return JR.c('org::allbinary::business::user::CreateUserFactory').getInstance_1($userHashMap);
        } else {
            return Any;
        }
    }
    method deleteWhere_2($key is copy, $value is copy) {
        {
            self.org::allbinary::logic::communication::sql::AbSqlBean::deleteWhere_2($key, $value);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, 'deleteWhere');
            }
            CATCH { default {
                my $jcaughtN80878 = JR.caught($_);
                if (JR.instanceOf($jcaughtN80878, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN80878;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'deleteWhere', $e);
            }
                } else {
                    JR.throw($jcaughtN80878);
                }
            } }
        }
    }
    method login_2($userName is copy, $password is copy) {
        {
            my $isUserNameAndPasswordCorrect = 0;
            my $result = self.org::allbinary::logic::communication::sql::AbSqlBean::getField_3(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME, $userName, JR.c('org::allbinary::business::user::UserData').jsget_PASSWORD);
            my $encryption = self.org::allbinary::logic::communication::sql::AbSqlBean::getField_3(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME, $userName, JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_ENCRYPTION);
            if (((($encryption).defined) && ($encryption.compareTo_1(self.jf_stringUtil.jf_EMPTY_STRING) != 0))) {
                $isUserNameAndPasswordCorrect = $result.compareTo_1(JR.c('org::allbinary::logic::control::crypt::SuperCrypt').new.jinit_SuperCrypt_1($encryption.intValue_0()).encrypt_1($password));
            } else {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                    $!jf_logUtil.putF_3((JR.s((JR.s('Command Success but login failed for user: ') ~ JR.s($userName))) ~ JR.s(' because user did not exist')), self, 'login');
                }
                return JR.c('org::allbinary::globals::GLOBALS2').jsget_LOGINFAILED;
            }
            if (($isUserNameAndPasswordCorrect == 0)) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                    my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                    $stringBuffer.append_1($!jf_COMMAND_SUCCESS_FOR_USER);
                    $stringBuffer.append_1($userName);
                    $stringBuffer.append_1($!jf_PASSWORD_LABEL);
                    $stringBuffer.append_1($password);
                    $stringBuffer.append_1($!jf_EQUALS);
                    $stringBuffer.append_1($result);
                    $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'login');
                }
                return JR.c('org::allbinary::globals::GLOBALS2').jsget_LOGINSUCCESS;
            } else {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                    my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                    $stringBuffer.append_1($!jf_COMMAND_SUCCESS_BUT_LOGIN_FAILED);
                    $stringBuffer.append_1($userName);
                    $stringBuffer.append_1($!jf_INVALID_PASSWORD_LABEL);
                    $stringBuffer.append_1(JR.c('org::allbinary::logic::control::crypt::SuperCrypt').new.jinit_SuperCrypt_1($encryption.intValue_0()).encrypt_1($password));
                    $stringBuffer.append_1($!jf_NOT_EQUAL);
                    $stringBuffer.append_1($result);
                    $stringBuffer.append_1($!jf_END_QUOTES);
                    $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'login');
                }
                return JR.c('org::allbinary::globals::GLOBALS2').jsget_LOGINFAILED;
            }
            CATCH { default {
                my $jcaughtN81252 = JR.caught($_);
                if (JR.instanceOf($jcaughtN81252, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN81252;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'login', $e);
            }
            return 'Error';
                } else {
                    JR.throw($jcaughtN81252);
                }
            } }
        }
    }
    method update_2($userName is copy, $updatedValues is copy) {
        self.org::allbinary::logic::communication::sql::AbSqlBean::updateWhere_3(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME, $userName, $updatedValues);
    }
    method dropTables_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::dropTable_0();
    }
    method createTableStatement_0() {
        my $entryData = JR.c('org::allbinary::business::entry::EntryData').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_CREATE_TABLE).append_1($!jf_tableName).append_1(self.jf_sqlStrings.jf_START).append_1(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::UserData').jsget_PREFIXNAME).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN).append_1(JR.c('org::allbinary::business::user::UserData').jsget_FIRSTNAME).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN).append_1(JR.c('org::allbinary::business::user::UserData').jsget_LASTNAME).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN).append_1(JR.c('org::allbinary::business::user::UserData').jsget_MIDDLENAME).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN).append_1(JR.c('org::allbinary::business::user::UserData').jsget_SUFFIXNAME).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN).append_1(JR.c('org::allbinary::business::user::UserData').jsget_COMPANY).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN).append_1(JR.c('org::allbinary::business::user::UserData').jsget_POSITIONATCOMPANY).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN).append_1(JR.c('org::allbinary::business::user::UserData').jsget_MAINEMAIL).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::UserData').jsget_SECONDARYEMAIL).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN).append_1(JR.c('org::allbinary::business::user::UserData').jsget_HOMEPHONE).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN).append_1(JR.c('org::allbinary::business::user::UserData').jsget_CELLPHONE).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN).append_1(JR.c('org::allbinary::business::user::UserData').jsget_WORKPHONE).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN).append_1(JR.c('org::allbinary::business::user::UserData').jsget_OTHERCONTACT).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN).append_1(JR.c('org::allbinary::business::user::UserData').jsget_ELECTRONICDEVICE).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN).append_1(JR.c('org::allbinary::business::user::UserData').jsget_FAX).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN).append_1(JR.c('org::allbinary::business::user::role::UserRoleData').jsget_NAME.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::UserData').jsget_CONFIGURATION).append_1(self.jf_sqlTypeStrings.jf_BLOB_NOT_NULL).append_1(JR.c('org::allbinary::business::user::UserData').jsget_PERMISSIONS).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN).append_1($entryData.jf_ENCRYPTION).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(JR.c('org::allbinary::business::user::UserData').jsget_SECRET).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN).append_1(JR.c('org::allbinary::business::user::UserData').jsget_PASSWORD).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($entryData.jf_ENABLE).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN).append_1($entryData.jf_TIMECREATED).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($entryData.jf_LASTMODIFIED).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(self.jf_sqlStrings.jf_PRIMARY_KEY).append_1(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME).append_1(self.jf_sqlStrings.jf_END);
        return $stringBuffer.toString_0();
    }
    method createTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::createTable_1(self.createTableStatement_0());
    }
    method dropTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::dropTable_0();
    }
}


JR.register('org::allbinary::data::tables::user::UserEntity', org::allbinary::data::tables::user::UserEntity);

