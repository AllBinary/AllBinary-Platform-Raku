# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.address
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::sql::AbSqlBean;
need org::allbinary::data::tables::user::address::StreetAddressesEntityInterface;
my $jci_StreetAddressesEntity;

class org::allbinary::data::tables::user::address::StreetAddressesEntity is org::allbinary::logic::communication::sql::AbSqlBean does org::allbinary::data::tables::user::address::StreetAddressesEntityInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_userName is rw = Any;

    submethod TWEAK() { $jci_StreetAddressesEntity or org::allbinary::data::tables::user::address::StreetAddressesEntity.jclinit; }

    method jclinit() {
        return if $jci_StreetAddressesEntity;
        $jci_StreetAddressesEntity = True;
        org::allbinary::logic::communication::sql::AbSqlBean.jclinit;
    }

    method initFields_StreetAddressesEntity() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_StreetAddressesEntity_0() {
        self.jinit_AbSqlBean_1(JR.c('org::allbinary::business::init::db::UserDbInitInfo').new.jinit_UserDbInitInfo_0());
        self.initFields_StreetAddressesEntity();
        self;
    }
    method jinit_StreetAddressesEntity_1($userName is copy) {
        self.jinit_AbSqlBean_1(JR.c('org::allbinary::business::init::db::UserDbInitInfo').new.jinit_UserDbInitInfo_0());
        self.initFields_StreetAddressesEntity();
        $!jf_userName = $userName;
        self;
    }
    method remove_1($index is copy) {
        {
            my $whereHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            $whereHashMap.put_2(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME, $!jf_userName);
            $whereHashMap.put_2(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_ID, $index.toString_0());
            self.org::allbinary::logic::communication::sql::AbSqlBean::deleteWhere_1($whereHashMap);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, 'remove');
            }
            CATCH { default {
                my $jcaughtN74323 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74323, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74323;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'remove', $e);
            }
                } else {
                    JR.throw($jcaughtN74323);
                }
            } }
        }
    }
    method add_1($address is copy) {
        self.add_2($address, JR.c('org::allbinary::data::tables::TableDataFactory').getInstance_0().jf_INTEGER_MAX_VALUE_STRING);
    }
    method add_2($address is copy, $index is copy) {
        {
            my $values = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $values.add_1($index);
            $values.add_1($!jf_userName);
            $values.add_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
            $values.add_1($address.getName_0());
            $values.add_1($address.getStreet_0());
            $values.add_1($address.getCity_0());
            $values.add_1($address.getState_0());
            $values.add_1($address.getCode_0());
            $values.add_1($address.getCountry_0());
            my $calendar = JR.c('java::util::Calendar').getInstance_0();
            my $time = JR.newString($calendar.getTimeInMillis_0().toString_0());
            $values.add_1($time);
            self.org::allbinary::logic::communication::sql::AbSqlBean::insert_1($values);
            self.setDefault_1(self.getLastId_0());
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, 'add');
            }
            CATCH { default {
                my $jcaughtN74935 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74935, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74935;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'add', $e);
            }
                } else {
                    JR.throw($jcaughtN74935);
                }
            } }
        }
    }
    method update_1($address is copy) {
        {
            my $addressHashMap = $address.toHashMap_0();
            my $whereKeyValuePairs = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            $whereKeyValuePairs.put_2(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_ID, $address.getId_0());
            $whereKeyValuePairs.put_2(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME, $!jf_userName);
            self.org::allbinary::logic::communication::sql::AbSqlBean::updateWhere_2($whereKeyValuePairs, $addressHashMap);
            self.setDefault_1($address.getId_0());
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, 'update');
            }
            CATCH { default {
                my $jcaughtN75867 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75867, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75867;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'add', $e);
            }
                } else {
                    JR.throw($jcaughtN75867);
                }
            } }
        }
    }
    method getLastId_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::getLargestIntegerInColumnWhere_3(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_ID, JR.c('org::allbinary::business::user::UserData').jsget_USERNAME, $!jf_userName);
    }
    method get_0() {
        {
            my $streetAddressVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            my $keyAndValue = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            $keyAndValue.put_2(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME, $!jf_userName);
            my $addressList = self.org::allbinary::logic::communication::sql::AbSqlBean::getRows_1($keyAndValue);
            my $size = $addressList.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $addressHashMap = $addressList.get_1($index);
                my $streetAddress = JR.c('org::allbinary::business::user::address::StreetAddress').new.jinit_StreetAddress_1($addressHashMap);
                if ((($streetAddress).defined)) {
                    $streetAddressVector.add_1($streetAddress);
                }
            }
            }
            return $streetAddressVector;
            CATCH { default {
                my $jcaughtN76549 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76549, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76549;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_commonStrings.jf_GET, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN76549);
                }
            } }
        }
    }
    method get_1($index is copy) {
        {
            my $keyAndValue = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            $keyAndValue.put_2(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME, $!jf_userName);
            $keyAndValue.put_2(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_ID, $index.toString_0());
            my $addressHashMap = self.org::allbinary::logic::communication::sql::AbSqlBean::getRow_1($keyAndValue);
            if ((($addressHashMap).defined)) {
                return JR.c('org::allbinary::business::user::address::StreetAddress').new.jinit_StreetAddress_1($addressHashMap);
            } else {
                return Any;
            }
            CATCH { default {
                my $jcaughtN77264 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77264, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77264;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_commonStrings.jf_GET, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN77264);
                }
            } }
        }
    }
    method getDefault_0() {
        {
            my $addressHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            my $updateKeyAndValue = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            $updateKeyAndValue.put_2(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_DEFAULT, JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_DEFAULT);
            $updateKeyAndValue.put_2(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME, $!jf_userName);
            $addressHashMap = self.org::allbinary::logic::communication::sql::AbSqlBean::getRow_1($updateKeyAndValue);
            if ((($addressHashMap).defined)) {
                my $streetAddress = JR.c('org::allbinary::business::user::address::StreetAddress').new.jinit_StreetAddress_1($addressHashMap);
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                    $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, 'getDefault');
                }
                return $streetAddress;
            } else {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                    $!jf_logUtil.putF_3('No Default Address Found', self, 'getDefault');
                }
                return Any;
            }
            CATCH { default {
                my $jcaughtN77777 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77777, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77777;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'getDefault', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN77777);
                }
            } }
        }
    }
    method setDefault_1($value is copy) {
        {
            my $updateKeyAndValue = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            my $whereKeyAndValue = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            $whereKeyAndValue.put_2(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME, $!jf_userName);
            my $streetAddress = self.getDefault_0();
            if ((($streetAddress).defined)) {
                $updateKeyAndValue.put_2(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_DEFAULT, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
                $whereKeyAndValue.put_2(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_ID, $streetAddress.getId_0());
                self.org::allbinary::logic::communication::sql::AbSqlBean::updateWhere_2($whereKeyAndValue, $updateKeyAndValue);
            }
            $whereKeyAndValue.put_2(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_ID, $value);
            $updateKeyAndValue.put_2(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_DEFAULT, JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_DEFAULT);
            self.org::allbinary::logic::communication::sql::AbSqlBean::updateWhere_2($whereKeyAndValue, $updateKeyAndValue);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, 'setDefault');
            }
            CATCH { default {
                my $jcaughtN78540 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78540, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78540;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'setShippingAddress', $e);
            }
                } else {
                    JR.throw($jcaughtN78540);
                }
            } }
        }
    }
    method getUserName_0() {
        return $!jf_userName;
    }
    method createTableStatement_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_CREATE_TABLE).append_1(self.getTableName_0()).append_1(self.jf_sqlStrings.jf_START).append_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_ID).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL).append_1(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_DEFAULT).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_NAME).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_STREET).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN).append_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_CITY).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN).append_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_STATE).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN).append_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_CODE).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN).append_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_COUNTRY).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN).append_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_TIMECREATED).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(self.jf_sqlStrings.jf_PRIMARY_KEY).append_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_ID).append_1(self.jf_sqlStrings.jf_END);
        return $stringBuffer.toString_0();
    }
    method createTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::createTable_1(self.createTableStatement_0());
    }
    method drop_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::dropTable_0();
    }
    method dropTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::dropTable_0();
    }
}


JR.register('org::allbinary::data::tables::user::address::StreetAddressesEntity', org::allbinary::data::tables::user::address::StreetAddressesEntity);

