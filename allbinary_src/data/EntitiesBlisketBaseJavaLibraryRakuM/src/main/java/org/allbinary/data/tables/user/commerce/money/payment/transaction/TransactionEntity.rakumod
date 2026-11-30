# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.money.payment.transaction
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::sql::AbSqlBean;
need org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionEntityInterface;
my $jci_TransactionEntity;

class org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionEntity is org::allbinary::logic::communication::sql::AbSqlBean does org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionEntityInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_tableName is rw = Any;

    submethod TWEAK() { $jci_TransactionEntity or org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionEntity.jclinit; }

    method jclinit() {
        return if $jci_TransactionEntity;
        $jci_TransactionEntity = True;
        org::allbinary::logic::communication::sql::AbSqlBean.jclinit;
    }

    method initFields_TransactionEntity() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_tableName = 'vtrans';
        self;
    }
    method jinit_TransactionEntity_0() {
        self.jinit_AbSqlBean_1(JR.c('org::allbinary::business::init::db::UserDbInitInfo').new.jinit_UserDbInitInfo_0());
        self.initFields_TransactionEntity();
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
                my $jcaughtN75004 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75004, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75004;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'remove', $e);
            }
                } else {
                    JR.throw($jcaughtN75004);
                }
            } }
        }
    }
    method add_3($userName is copy, $orderNumber is copy, $paymentTransactionInterface is copy) {
        {
            my $values = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $values.add_1($orderNumber);
            $values.add_1($userName);
            $values.addAllList_1($paymentTransactionInterface.toVector_0());
            my $calendar = JR.c('java::util::Calendar').getInstance_0();
            my $time = JR.newString($calendar.getTimeInMillis_0().toString_0());
            $values.add_1($time);
            $values.add_1($time);
            self.org::allbinary::logic::communication::sql::AbSqlBean::insert_1($values);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, 'add');
            }
            CATCH { default {
                my $jcaughtN75527 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75527, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75527;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'add', $e);
            }
                } else {
                    JR.throw($jcaughtN75527);
                }
            } }
        }
    }
    method createTableStatement_0() {
        my $paymentTransactionKeysFactory = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_CREATE_TABLE);
        $stringBuffer.append_1($!jf_tableName);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_START);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_ID).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_TRXTYPE.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_TENDER.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_ACCT.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_EXPDATE.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_AMT.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_AUTHCODE.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_MICR.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_CHECKNUM.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_NAME.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_STREET.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_CITY.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_STATE.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_ZIP.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_DL.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_EMAIL.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_COMMENT1.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_COMMENT2.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_ORIGID.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_PONUM.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_DESC.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_DESC1TO4.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_INVNUM.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_SHIPTOZIP.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_SWIPE.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_TAXAMT.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_COMMCARD.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_DUTYAMT.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_FREIGHTAMT.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_ORDERDATE.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_TAXEXEMPT.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_COUNTRYCODE.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_CUSTCODE.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_CVV2.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_ABA.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_ACCTTYPE.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_DISCOUNT.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_FIRSTNAME.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_LASTNAME.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_SHIPFROMZIP.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_PRENOTE.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_CHKTYPE.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_DOB.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_PHONENUM.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_SS.toString_0()).append_1(' VARCHAR(30) NOT NULL,').append_1($paymentTransactionKeysFactory.jf_COMPANYNAME.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_COUNTRY.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_SHIPTOCITY.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_SHIPTOFIRSTNAME.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_SHIPTOLASTNAME.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_SHIPTOSTATE.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_SHIPTOSTREET.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_SPECIAL1.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_SPECIAL2.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.jf_SPECIAL3.toString_0()).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_TIMECREATED).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(self.jf_sqlStrings.jf_PRIMARY_KEY).append_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_ID).append_1(self.jf_sqlStrings.jf_END);
        return $stringBuffer.toString_0();
    }
    method createTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::createTable_1(self.createTableStatement_0());
    }
    method dropTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::dropTable_0();
    }
}


JR.register('org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionEntity', org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionEntity);

