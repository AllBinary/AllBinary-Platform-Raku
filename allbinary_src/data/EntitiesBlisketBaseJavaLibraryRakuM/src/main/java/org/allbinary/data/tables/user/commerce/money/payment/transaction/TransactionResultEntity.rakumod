# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.money.payment.transaction
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::sql::AbSqlBean;
need org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionResultEntityInterface;
my $jci_TransactionResultEntity;

class org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionResultEntity is org::allbinary::logic::communication::sql::AbSqlBean does org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionResultEntityInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_tableName is rw = Any;

    submethod TWEAK() { $jci_TransactionResultEntity or org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionResultEntity.jclinit; }

    method jclinit() {
        return if $jci_TransactionResultEntity;
        $jci_TransactionResultEntity = True;
        org::allbinary::logic::communication::sql::AbSqlBean.jclinit;
    }

    method initFields_TransactionResultEntity() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_tableName = 'vresults';
        self;
    }
    method jinit_TransactionResultEntity_0() {
        self.jinit_AbSqlBean_1(JR.c('org::allbinary::business::init::db::UserDbInitInfo').new.jinit_UserDbInitInfo_0());
        self.initFields_TransactionResultEntity();
        self.setTableName_1($!jf_tableName);
        self;
    }
    method remove_2($userName is copy, $orderNumber is copy) {
        {
            my $whereHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            $whereHashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_ID, $orderNumber);
            $whereHashMap.put_2(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME, $userName);
            self.org::allbinary::logic::communication::sql::AbSqlBean::deleteWhere_1($whereHashMap);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, 'remove');
            }
            CATCH { default {
                my $jcaughtN74421 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74421, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74421;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'remove', $e);
            }
                } else {
                    JR.throw($jcaughtN74421);
                }
            } }
        }
    }
    method add_3($userName is copy, $orderNumber is copy, $transactionResultInterface is copy) {
        {
            my $values = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $values.add_1($orderNumber);
            $values.add_1($userName);
            $values.addAllList_1($transactionResultInterface.getValues_0());
            my $calendar = JR.c('java::util::Calendar').getInstance_0();
            my $time = $calendar.getTimeInMillis_0().toString_0();
            $values.add_1($time);
            $values.add_1($time);
            self.org::allbinary::logic::communication::sql::AbSqlBean::insert_1($values);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, 'add');
            }
            CATCH { default {
                my $jcaughtN74944 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74944, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74944;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'add', $e);
            }
                } else {
                    JR.throw($jcaughtN74944);
                }
            } }
        }
    }
    method getTransactionResultInterface_1($orderNumber is copy) {
        {
            my $resultHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            my $updateKeyAndValue = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            $updateKeyAndValue.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_ID, $orderNumber);
            $resultHashMap = self.org::allbinary::logic::communication::sql::AbSqlBean::getRow_1($updateKeyAndValue);
            if ((($resultHashMap).defined)) {
                my $transactionResult = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::TransactionResult').new.jinit_TransactionResult_1($resultHashMap);
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                    $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, 'getTransactionResultInterface');
                }
                return $transactionResult;
            } else {
                return Any;
            }
            CATCH { default {
                my $jcaughtN75638 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75638, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75638;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'getTransactionResultInterface', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN75638);
                }
            } }
        }
    }
    method createTableStatement_0() {
        my $paymentTransactionKeysFactory = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_CREATE_TABLE).append_1($!jf_tableName).append_1(self.jf_sqlStrings.jf_START).append_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_ID).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($paymentTransactionKeysFactory.jf_RESULT.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_INT_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_PNREF.toString_0()).append_1(self.jf_sqlTypeStrings.jf_TWELVE_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($paymentTransactionKeysFactory.jf_RESPMSG.toString_0()).append_1(self.jf_sqlTypeStrings.jf_BLOB_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_AUTHCODE.toString_0()).append_1(self.jf_sqlTypeStrings.jf_SIX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_AVSADDR.toString_0()).append_1(self.jf_sqlTypeStrings.jf_ONE_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($paymentTransactionKeysFactory.jf_AVSZIP.toString_0()).append_1(self.jf_sqlTypeStrings.jf_ONE_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_ORIGRESULT.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_STATUS.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($paymentTransactionKeysFactory.jf_FRAUDCODE.toString_0()).append_1(self.jf_sqlTypeStrings.jf_TWO_INT_NOT_NULL);
        $stringBuffer.append_1($paymentTransactionKeysFactory.jf_FRAUDMSG.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_INT_NOT_NULL);
        $stringBuffer.append_1($paymentTransactionKeysFactory.jf_ERRCODE.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_INT_NOT_NULL);
        $stringBuffer.append_1($paymentTransactionKeysFactory.jf_SCORE.toString_0()).append_1(self.jf_sqlTypeStrings.jf_THREE_INT_NOT_NULL);
        $stringBuffer.append_1($paymentTransactionKeysFactory.jf_REASON1.toString_0()).append_1(self.jf_sqlTypeStrings.jf_FOUR_INT_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_REASON2.toString_0()).append_1(self.jf_sqlTypeStrings.jf_FOUR_INT_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_REASON3.toString_0());
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_FOUR_INT_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_EXCEPTION1.toString_0()).append_1(self.jf_sqlTypeStrings.jf_FOUR_INT_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_EXCEPTION2.toString_0()).append_1(self.jf_sqlTypeStrings.jf_FOUR_INT_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_EXCEPTION3.toString_0()).append_1(self.jf_sqlTypeStrings.jf_FOUR_INT_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_EXCEPTION4.toString_0()).append_1(self.jf_sqlTypeStrings.jf_FOUR_INT_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_EXCEPTION5.toString_0()).append_1(self.jf_sqlTypeStrings.jf_FOUR_INT_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_EXCEPTION6.toString_0()).append_1(self.jf_sqlTypeStrings.jf_FOUR_INT_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_EXCEPTION7.toString_0()).append_1(self.jf_sqlTypeStrings.jf_FOUR_INT_NOT_NULL).append_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_TIMECREATED).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(self.jf_sqlStrings.jf_PRIMARY_KEY).append_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_ID).append_1(self.jf_sqlStrings.jf_END);
        return $stringBuffer.toString_0();
    }
    method createTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::createTable_1(self.createTableStatement_0());
    }
    method dropTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::dropTable_0();
    }
}


JR.register('org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionResultEntity', org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionResultEntity);

