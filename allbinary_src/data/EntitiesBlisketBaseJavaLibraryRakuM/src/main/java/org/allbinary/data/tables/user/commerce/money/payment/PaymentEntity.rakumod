# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.money.payment
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::sql::AbSqlBean;
need org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityInterface;
my $jci_PaymentEntity;

class org::allbinary::data::tables::user::commerce::money::payment::PaymentEntity is org::allbinary::logic::communication::sql::AbSqlBean does org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_tableName is rw = Any;

    submethod TWEAK() { $jci_PaymentEntity or org::allbinary::data::tables::user::commerce::money::payment::PaymentEntity.jclinit; }

    method jclinit() {
        return if $jci_PaymentEntity;
        $jci_PaymentEntity = True;
        org::allbinary::logic::communication::sql::AbSqlBean.jclinit;
    }

    method initFields_PaymentEntity() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_tableName = 'payment';
        self;
    }
    method jinit_PaymentEntity_0() {
        self.jinit_AbSqlBean_1(JR.c('org::allbinary::business::init::db::UserDbInitInfo').new.jinit_UserDbInitInfo_0());
        self.initFields_PaymentEntity();
        self.setTableName_1($!jf_tableName);
        self;
    }
    method getLastId_1($userName is copy) {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::getLargestIntegerInColumnWhere_3(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_ID, JR.c('org::allbinary::business::user::UserData').jsget_USERNAME, $userName);
    }
    method setDefault_2($userName is copy, $index is copy) {
        {
            my $updateKeyAndValue = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            my $whereKeyAndValue = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            $whereKeyAndValue.put_2(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME, $userName);
            my $paymentInterface = self.getDefault_1($userName);
            if ((($paymentInterface).defined)) {
                $updateKeyAndValue.put_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_DEFAULT, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
                $whereKeyAndValue.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_ID, $paymentInterface.getId_0());
                self.org::allbinary::logic::communication::sql::AbSqlBean::updateWhere_2($whereKeyAndValue, $updateKeyAndValue);
            }
            $updateKeyAndValue.put_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_DEFAULT, JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_DEFAULT);
            $whereKeyAndValue.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_ID, $index.toString_0());
            self.org::allbinary::logic::communication::sql::AbSqlBean::updateWhere_2($whereKeyAndValue, $updateKeyAndValue);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, 'setDefault');
            }
            CATCH { default {
                my $jcaughtN75781 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75781, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75781;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'setDefault', $e);
            }
                } else {
                    JR.throw($jcaughtN75781);
                }
            } }
        }
    }
    method get_1($userName is copy) {
        {
            my $paymentVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            my $keyAndValue = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            $keyAndValue.put_2(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME, $userName);
            my $paymentList = self.org::allbinary::logic::communication::sql::AbSqlBean::getRows_1($keyAndValue);
            my $size = $paymentList.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $paymentHashMap = $paymentList.get_1($index);
                my $payment = JR.c('org::allbinary::business::user::commerce::money::payment::Payment').new.jinit_Payment_1($paymentHashMap);
                if ((($payment).defined)) {
                    $paymentVector.add_1($payment);
                }
            }
            }
            return $paymentVector;
            CATCH { default {
                my $jcaughtN76670 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76670, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76670;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_commonStrings.jf_GET, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN76670);
                }
            } }
        }
    }
    method getDefault_1($userName is copy) {
        {
            my $paymentHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            my $updateKeyAndValue = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            $updateKeyAndValue.put_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_DEFAULT, JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_DEFAULT);
            $updateKeyAndValue.put_2(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME, $userName);
            $paymentHashMap = self.org::allbinary::logic::communication::sql::AbSqlBean::getRow_1($updateKeyAndValue);
            if ((($paymentHashMap).defined)) {
                my $payment = JR.c('org::allbinary::business::user::commerce::money::payment::Payment').new.jinit_Payment_1($paymentHashMap);
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                    $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, 'getDefault');
                }
                return $payment;
            } else {
                return Any;
            }
            CATCH { default {
                my $jcaughtN77398 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77398, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77398;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'getDefault', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN77398);
                }
            } }
        }
    }
    method remove_2($userName is copy, $index is copy) {
        {
            my $whereHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            $whereHashMap.put_2(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME, $userName);
            $whereHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_ID, $index.toString_0());
            self.org::allbinary::logic::communication::sql::AbSqlBean::deleteWhere_1($whereHashMap);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, 'remove');
            }
            CATCH { default {
                my $jcaughtN78107 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78107, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78107;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'remove', $e);
            }
                } else {
                    JR.throw($jcaughtN78107);
                }
            } }
        }
    }
    method add_2($userName is copy, $paymentInterface is copy) {
        {
            my $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $vector.add_1(JR.c('org::allbinary::data::generator::PaymentIdGenerator').new.jinit_PaymentIdGenerator_0().getNext_0());
            $vector.add_1($userName);
            $vector.add_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
            $vector.add_1($paymentInterface.getName_0());
            $vector.add_1($paymentInterface.getType_0());
            $vector.add_1($paymentInterface.getExpiration_0());
            my $random = JR.c('java::util::Random').new.jinit_Random_0().nextInt_1(JR.c('org::allbinary::logic::control::crypt::SuperCrypt').jsget_KEYMAX);
            $vector.add_1(JR.c('org::allbinary::logic::control::crypt::SuperCrypt').new.jinit_SuperCrypt_1($random).encrypt_1($paymentInterface.getNumber_0()));
            $vector.add_1($random.toString_0());
            my $calendar = JR.c('java::util::Calendar').getInstance_0();
            my $time = JR.newString($calendar.getTimeInMillis_0().toString_0());
            $vector.add_1($time);
            self.org::allbinary::logic::communication::sql::AbSqlBean::insert_1($vector);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, 'add');
            }
            CATCH { default {
                my $jcaughtN78638 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78638, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78638;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'add', $e);
            }
                } else {
                    JR.throw($jcaughtN78638);
                }
            } }
        }
    }
    method createTableStatement_0() {
        my $entryData = JR.c('org::allbinary::business::entry::EntryData').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_CREATE_TABLE).append_1($!jf_tableName).append_1(self.jf_sqlStrings.jf_START).append_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_ID).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL).append_1(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($entryData.jf_DEFAULT).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_NAME).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_TYPE).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_EXPIRATION).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_NUMBER).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($entryData.jf_ENCRYPTION).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($entryData.jf_TIMECREATED).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(self.jf_sqlStrings.jf_PRIMARY_KEY).append_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_ID).append_1(self.jf_sqlStrings.jf_END);
        return $stringBuffer.toString_0();
    }
    method createTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::createTable_1(self.createTableStatement_0());
    }
    method drop_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::dropTable_0();
    }
    method insert_1($values is copy) {
        self.org::allbinary::logic::communication::sql::AbSqlBean::insert_1($values);
    }
    method dropTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::dropTable_0();
    }
}


JR.register('org::allbinary::data::tables::user::commerce::money::payment::PaymentEntity', org::allbinary::data::tables::user::commerce::money::payment::PaymentEntity);

