# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.money.payment.gateway
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::sql::AbSqlBean;
need org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityInterface;
my $jci_PaymentGatewayEntity;

class org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntity is org::allbinary::logic::communication::sql::AbSqlBean does org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_tableName is rw = Any;

    submethod TWEAK() { $jci_PaymentGatewayEntity or org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntity.jclinit; }

    method jclinit() {
        return if $jci_PaymentGatewayEntity;
        $jci_PaymentGatewayEntity = True;
        org::allbinary::logic::communication::sql::AbSqlBean.jclinit;
    }

    method initFields_PaymentGatewayEntity() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_tableName = 'paymentgateways';
        self;
    }
    method jinit_PaymentGatewayEntity_0() {
        self.jinit_AbSqlBean_1(JR.c('org::allbinary::business::init::db::UserDbInitInfo').new.jinit_UserDbInitInfo_0());
        self.initFields_PaymentGatewayEntity();
        self.setTableName_1($!jf_tableName);
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_CONSTRUCTOR, self, self.jf_commonStrings.jf_CONSTRUCTOR);
        }
        self;
    }
    method add_1($paymentGatewayInterface is copy) {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, 'add');
            }
            my $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $vector.add_1(JR.c('org::allbinary::data::generator::PaymentGatewayIdGenerator').new.jinit_PaymentGatewayIdGenerator_0().getNext_0());
            $vector.addAllList_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayEncryptedMapping').new.jinit_PaymentGatewayEncryptedMapping_1($paymentGatewayInterface).toVector_0());
            my $calendar = JR.c('java::util::Calendar').getInstance_0();
            my $time = JR.newString($calendar.getTimeInMillis_0().toString_0());
            $vector.add_1($time);
            $vector.add_1($time);
            self.org::allbinary::logic::communication::sql::AbSqlBean::insert_1($vector);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_END, self, 'add');
            }
            CATCH { default {
                my $jcaughtN76180 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76180, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76180;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'add', $e);
            }
                } else {
                    JR.throw($jcaughtN76180);
                }
            } }
        }
    }
    method update_1($paymentGatewayInterface is copy) {
        {
            my $calendar = JR.c('java::util::Calendar').getInstance_0();
            my $time = JR.newString($calendar.getTimeInMillis_0().toString_0());
            $paymentGatewayInterface.setLastModified_1($time);
            my $whereKeyValuePairs = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            $whereKeyValuePairs.put_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME.toString_0(), $paymentGatewayInterface.getStoreName_0());
            $whereKeyValuePairs.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_NAME.toString_0(), $paymentGatewayInterface.getName_0());
            if ((($whereKeyValuePairs.get_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_TIMECREATED)).defined)) {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Don\'t update TimeCreated for update'));
            }
            my $updateHashMap = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayEncryptedMapping').new.jinit_PaymentGatewayEncryptedMapping_1($paymentGatewayInterface).toHashMap_0();
            self.org::allbinary::logic::communication::sql::AbSqlBean::updateWhere_2($whereKeyValuePairs, $updateHashMap);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, 'update');
            }
            CATCH { default {
                my $jcaughtN76969 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76969, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76969;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'update', $e);
            }
                } else {
                    JR.throw($jcaughtN76969);
                }
            } }
        }
    }
    method getPaymentGatewayInterface_2($storeName is copy, $paymentType is copy) {
        {
            my $paymentGatewayHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            my $whereKeyAndValue = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            $whereKeyAndValue.put_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME.toString_0(), $storeName);
            $whereKeyAndValue.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_NAME.toString_0(), $paymentType.getName_0());
            $paymentGatewayHashMap = self.org::allbinary::logic::communication::sql::AbSqlBean::getRow_1($whereKeyAndValue);
            if ((($paymentGatewayHashMap).defined)) {
                my $userName = $paymentGatewayHashMap.get_1(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME.toString_0());
                my $password = $paymentGatewayHashMap.get_1(JR.c('org::allbinary::business::user::UserData').jsget_PASSWORD.toString_0());
                my $special1 = $paymentGatewayHashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL1.toString_0());
                my $special2 = $paymentGatewayHashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL2.toString_0());
                my $special3 = $paymentGatewayHashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL3.toString_0());
                my $special4 = $paymentGatewayHashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL4.toString_0());
                my $special5 = $paymentGatewayHashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL5.toString_0());
                my $special6 = $paymentGatewayHashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL6.toString_0());
                my $special7 = $paymentGatewayHashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL7.toString_0());
                my $special8 = $paymentGatewayHashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL8.toString_0());
                my $special9 = $paymentGatewayHashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL9.toString_0());
                my $superCrypt = JR.c('org::allbinary::logic::control::crypt::SuperCrypt').new.jinit_SuperCrypt_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_CRYPTNUM);
                $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME.toString_0(), $superCrypt.decrypt_1($userName));
                $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::UserData').jsget_PASSWORD.toString_0(), $superCrypt.decrypt_1($password));
                $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL1.toString_0(), $superCrypt.decrypt_1($special1));
                $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL2.toString_0(), $superCrypt.decrypt_1($special2));
                $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL3.toString_0(), $superCrypt.decrypt_1($special3));
                $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL4.toString_0(), $superCrypt.decrypt_1($special4));
                $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL5.toString_0(), $superCrypt.decrypt_1($special5));
                $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL6.toString_0(), $superCrypt.decrypt_1($special6));
                $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL7.toString_0(), $superCrypt.decrypt_1($special7));
                $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL8.toString_0(), $superCrypt.decrypt_1($special8));
                $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL9.toString_0(), $superCrypt.decrypt_1($special9));
                my $paymentGatewayInterface = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterfaceFactory').new.jinit_PaymentGatewayInterfaceFactory_0().getInstance_1($paymentGatewayHashMap);
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                    $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, 'getPaymentGatewayInterface()');
                }
                return $paymentGatewayInterface;
            } else {
                return JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterfaceFactory').new.jinit_PaymentGatewayInterfaceFactory_0().getInstance_1($paymentType);
            }
            CATCH { default {
                my $jcaughtN77809 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77809, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77809;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4((JR.s('Command Failed for paymentType: ') ~ JR.s($paymentType.getName_0())), self, 'getPaymentGatewayInterface', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN77809);
                }
            } }
        }
    }
    method findPaymentTypeVectorByStore_1($storeName is copy) {
        {
            my $paymentGatewayNameVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $paymentGatewayNameVector = self.org::allbinary::logic::communication::sql::AbSqlBean::getColumnWhere_3(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_NAME.toString_0(), JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME.toString_0(), $storeName);
            if ((($paymentGatewayNameVector).defined)) {
                my $paymentGatewayVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
                my $size = $paymentGatewayNameVector.size_0();
                {
                    my $i = 0;
                    loop (; ($i < $size); JR.inc('INT', $i, 1)) {
                    my $paymentTypeString = $paymentGatewayNameVector.get_1($i);
                    my $paymentType = JR.c('org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil').getInstance_0().get_1($paymentTypeString);
                    $paymentGatewayVector.add_1($paymentType);
                }
                }
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                    $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, 'findPaymentTypeVectorByStore()');
                }
                return $paymentGatewayVector;
            } else {
                return JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            }
            CATCH { default {
                my $jcaughtN80347 = JR.caught($_);
                if (JR.instanceOf($jcaughtN80347, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN80347;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'findPaymentTypeVectorByStore', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN80347);
                }
            } }
        }
    }
    method remove_2($storeName is copy, $paymentType is copy) {
        {
            my $whereHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            $whereHashMap.put_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME.toString_0(), $storeName);
            $whereHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_NAME.toString_0(), $paymentType.getName_0());
            self.org::allbinary::logic::communication::sql::AbSqlBean::deleteWhere_1($whereHashMap);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, 'remove');
            }
            CATCH { default {
                my $jcaughtN81193 = JR.caught($_);
                if (JR.instanceOf($jcaughtN81193, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN81193;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'remove', $e);
            }
                } else {
                    JR.throw($jcaughtN81193);
                }
            } }
        }
    }
    method createTableStatement_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_CREATE_TABLE);
        $stringBuffer.append_1($!jf_tableName);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_START);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_ID.toString_0());
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_ENABLE);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_NAME.toString_0());
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_METHOD);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_MODE.toString_0());
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_TESTPROTOCOL.toString_0());
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_TESTSERVER.toString_0());
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_TESTPORT.toString_0());
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_TESTPATH.toString_0());
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SERVERPROTOCOL.toString_0());
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SERVER.toString_0());
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SERVERPORT.toString_0());
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SERVERPATH.toString_0());
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::UserData').jsget_PASSWORD);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_TIMEOUT.toString_0());
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_PROXYPROTOCOL.toString_0());
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_PROXYSERVER.toString_0());
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_PROXYPORT.toString_0());
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_PROXYPATH.toString_0());
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_PROXYUSERNAME.toString_0());
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_PROXYPASSWORD.toString_0());
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_PROXYTIMEOUT.toString_0());
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL1.toString_0());
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL2.toString_0());
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL3.toString_0());
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL4.toString_0());
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL5.toString_0());
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL6.toString_0());
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL7.toString_0());
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL8.toString_0());
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL9.toString_0());
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_TIMECREATED);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_PRIMARY_KEY);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_ID.toString_0());
        $stringBuffer.append_1(self.jf_sqlStrings.jf_END);
        return $stringBuffer.toString_0();
    }
    method createTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::createTable_1(self.createTableStatement_0());
    }
    method dropTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::dropTable_0();
    }
}


JR.register('org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntity', org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntity);

