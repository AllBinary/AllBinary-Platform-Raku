# Generated Code Do Not Modify
# package org.allbinary.business.installer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::sql::AbDatabaseManagement;
my $jci_InitDbCrypted;

class org::allbinary::business::installer::InitDbCrypted is org::allbinary::logic::communication::sql::AbDatabaseManagement {
    has $.jf_logUtil is rw = Any;
    has $.jf_userDbInitInfo is rw = Any;
    has $.jf_inventoryDbInitInfo is rw = Any;
    has $.jf_historyDbInitInfo is rw = Any;
    has $.jf_staticpagesDbInitInfo is rw = Any;
    has $.jf_logDbInitInfo is rw = Any;
    has $.jf_SQL_FILE is rw = Any;

    submethod TWEAK() { $jci_InitDbCrypted or org::allbinary::business::installer::InitDbCrypted.jclinit; }

    method jclinit() {
        return if $jci_InitDbCrypted;
        $jci_InitDbCrypted = True;
        org::allbinary::logic::communication::sql::AbDatabaseManagement.jclinit;
    }

    method initFields_InitDbCrypted() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_SQL_FILE = 'initWeblisket.sql';
        self;
    }
    method jinit_InitDbCrypted_1($databaseConnectionInfoInterface is copy) {
        self.jinit_AbDatabaseManagement_1($databaseConnectionInfoInterface);
        self.initFields_InitDbCrypted();
        self;
    }
    method addUsers_0() {
        {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_METHOD_ADD_USERS);
            $!jf_userDbInitInfo = JR.c('org::allbinary::business::init::db::UserDbInitInfo').new.jinit_UserDbInitInfo_0();
            $!jf_inventoryDbInitInfo = JR.c('org::allbinary::business::init::db::InventoryDbInitInfo').new.jinit_InventoryDbInitInfo_0();
            $!jf_historyDbInitInfo = JR.c('org::allbinary::business::init::db::HistoryDbInitInfo').new.jinit_HistoryDbInitInfo_0();
            $!jf_staticpagesDbInitInfo = JR.c('org::allbinary::business::init::db::StaticPagesDbInitInfo').new.jinit_StaticPagesDbInitInfo_0();
            $!jf_logDbInitInfo = JR.c('org::allbinary::business::init::db::LogDbInitInfo').new.jinit_LogDbInitInfo_0();
            my $CUSTOMERDB = $!jf_userDbInitInfo.getName_0();
            my $CUSTOMERDBUSER = $!jf_userDbInitInfo.getUserName_0();
            my $CUSTOMERDBPASSWORD = $!jf_userDbInitInfo.getPassword_0();
            if ((!self.addDbUser_3($CUSTOMERDB, $CUSTOMERDBUSER, $CUSTOMERDBPASSWORD))) {
                $!jf_logUtil.putF_3((JR.str(self.jf_UNABLE_TO_CREATE_USER) ~ JR.s($CUSTOMERDBUSER)), self, self.jf_METHOD_ADD_USERS);
                return False;
            }
            my $INVENTORYDB = $!jf_inventoryDbInitInfo.getName_0();
            my $INVENTORYDBUSER = $!jf_inventoryDbInitInfo.getUserName_0();
            my $INVENTORYDBPASSWORD = $!jf_inventoryDbInitInfo.getPassword_0();
            if ((!self.addDbUser_3($INVENTORYDB, $INVENTORYDBUSER, $INVENTORYDBPASSWORD))) {
                $!jf_logUtil.putF_3((JR.str(self.jf_UNABLE_TO_CREATE_USER) ~ JR.s($INVENTORYDBUSER)), self, self.jf_METHOD_ADD_USERS);
                return False;
            }
            my $HISTORYDB = $!jf_historyDbInitInfo.getName_0();
            my $HISTORYDBUSER = $!jf_historyDbInitInfo.getUserName_0();
            my $HISTORYDBPASSWORD = $!jf_historyDbInitInfo.getPassword_0();
            if ((!self.addDbUser_3($HISTORYDB, $HISTORYDBUSER, $HISTORYDBPASSWORD))) {
                $!jf_logUtil.putF_3((JR.str(self.jf_UNABLE_TO_CREATE_USER) ~ JR.s($HISTORYDBUSER)), self, self.jf_METHOD_ADD_USERS);
                return False;
            }
            my $STATICPAGESDB = $!jf_staticpagesDbInitInfo.getName_0();
            my $STATICPAGESDBUSER = $!jf_staticpagesDbInitInfo.getUserName_0();
            my $STATICPAGESDBPASSWORD = $!jf_staticpagesDbInitInfo.getPassword_0();
            if ((!self.addDbUser_3($STATICPAGESDB, $STATICPAGESDBUSER, $STATICPAGESDBPASSWORD))) {
                $!jf_logUtil.putF_3((JR.str(self.jf_UNABLE_TO_CREATE_USER) ~ JR.s($STATICPAGESDBUSER)), self, self.jf_METHOD_ADD_USERS);
                return False;
            }
            my $LOGDB = $!jf_logDbInitInfo.getName_0();
            my $LOGDBUSER = $!jf_logDbInitInfo.getUserName_0();
            my $LOGDBPASSWORD = $!jf_logDbInitInfo.getPassword_0();
            if ((!self.addDbUser_3($LOGDB, $LOGDBUSER, $LOGDBPASSWORD))) {
                $!jf_logUtil.putF_3((JR.str(self.jf_UNABLE_TO_CREATE_USER) ~ JR.s($LOGDBUSER)), self, self.jf_METHOD_ADD_USERS);
                return False;
            }
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_END, self, self.jf_METHOD_ADD_USERS);
            return True;
            CATCH { default {
                my $jcaughtN76049 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76049, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76049;
            $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_METHOD_ADD_USERS, $e);
            return True;
                } else {
                    JR.throw($jcaughtN76049);
                }
            } }
        }
    }
    method addDatabases_0() {
        {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_METHOD_ADD_DATABASES);
            $!jf_userDbInitInfo = JR.c('org::allbinary::business::init::db::UserDbInitInfo').new.jinit_UserDbInitInfo_0();
            $!jf_inventoryDbInitInfo = JR.c('org::allbinary::business::init::db::InventoryDbInitInfo').new.jinit_InventoryDbInitInfo_0();
            $!jf_historyDbInitInfo = JR.c('org::allbinary::business::init::db::HistoryDbInitInfo').new.jinit_HistoryDbInitInfo_0();
            $!jf_staticpagesDbInitInfo = JR.c('org::allbinary::business::init::db::StaticPagesDbInitInfo').new.jinit_StaticPagesDbInitInfo_0();
            $!jf_logDbInitInfo = JR.c('org::allbinary::business::init::db::LogDbInitInfo').new.jinit_LogDbInitInfo_0();
            my $CUSTOMERDB = $!jf_userDbInitInfo.getName_0();
            if ((!self.addDb_1($CUSTOMERDB))) {
                $!jf_logUtil.putF_3((JR.str(self.jf_UNABLE_TO_CREATE_DATABASE) ~ JR.s($CUSTOMERDB)), self, self.jf_METHOD_ADD_DATABASES);
                return False;
            }
            my $INVENTORYDB = $!jf_inventoryDbInitInfo.getName_0();
            if ((!self.addDb_1($INVENTORYDB))) {
                $!jf_logUtil.putF_3((JR.str(self.jf_UNABLE_TO_CREATE_DATABASE) ~ JR.s($INVENTORYDB)), self, self.jf_METHOD_ADD_DATABASES);
                return False;
            }
            my $HISTORYDB = $!jf_historyDbInitInfo.getName_0();
            if ((!self.addDb_1($HISTORYDB))) {
                $!jf_logUtil.putF_3((JR.str(self.jf_UNABLE_TO_CREATE_DATABASE) ~ JR.s($HISTORYDB)), self, self.jf_METHOD_ADD_DATABASES);
                return False;
            }
            my $STATICPAGESDB = $!jf_staticpagesDbInitInfo.getName_0();
            if ((!self.addDb_1($STATICPAGESDB))) {
                $!jf_logUtil.putF_3((JR.str(self.jf_UNABLE_TO_CREATE_DATABASE) ~ JR.s($STATICPAGESDB)), self, self.jf_METHOD_ADD_DATABASES);
                return False;
            }
            my $LOGDB = $!jf_logDbInitInfo.getName_0();
            if ((!self.addDb_1($LOGDB))) {
                $!jf_logUtil.putF_3((JR.str(self.jf_UNABLE_TO_CREATE_DATABASE) ~ JR.s($LOGDB)), self, self.jf_METHOD_ADD_DATABASES);
                return False;
            }
            my $file = JR.c('org::allbinary::logic::io::file::FileFactory').getInstance_0().getInstance_1($!jf_SQL_FILE);
            $file.createNewFile_0();
            my $idOutData = JR.c('org::allbinary::logic::io::DataOutputStreamFactory').getInstance_0().getInstanceForAbFile_1($file);
            $idOutData.writeBytes_1(self.jf_sqlCommandLog.toString_0());
            return True;
            CATCH { default {
                my $jcaughtN77890 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77890, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77890;
            $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_METHOD_ADD_DATABASES, $e);
            return True;
                } else {
                    JR.throw($jcaughtN77890);
                }
            } }
        }
    }
    method addTables_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_METHOD_ADD_TABLES);
            $stringBuffer.append_1(JR.c('org::allbinary::data::tables::user::UserEntityFactory').getInstance_0().createTable_0());
            $stringBuffer.append_1(JR.c('org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory').getInstance_0().getStoreFrontsEntityInstance_0().createTable_0());
            $stringBuffer.append_1(JR.c('org::allbinary::data::tables::user::address::billing::BillingAddressesEntityFactory').getInstance_0().getInstance_1(self.jf_stringUtil.jf_EMPTY_STRING).createTable_0());
            $stringBuffer.append_1(JR.c('org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntityFactory').getInstance_0().getInstance_1(self.jf_stringUtil.jf_EMPTY_STRING).createTable_0());
            $stringBuffer.append_1(JR.c('org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory').getInstance_0().getPaymentEntityInstance_0().createTable_0());
            $stringBuffer.append_1(JR.c('org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityFactory').getInstance_0().getQuoteRequestEntityInstance_0().createTable_0());
            $stringBuffer.append_1(JR.c('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory').getInstance_0().createTable_0());
            $stringBuffer.append_1(JR.c('org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntityFactory').getInstance_0().createTable_0());
            $stringBuffer.append_1(JR.c('org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionEntityFactory').getInstance_0().getTransactionEntityInstance_0().createTable_0());
            $stringBuffer.append_1(JR.c('org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionResultEntityFactory').getInstance_0().getTransactionResultEntityInstance_0().createTable_0());
            $stringBuffer.append_1(JR.c('org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory').getInstance_0().createTable_0());
            $stringBuffer.append_1(JR.c('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory').getInstance_0().getInventoryEntityInstance_0().createTable_0());
            $stringBuffer.append_1(JR.c('org::allbinary::business::init::InitInfoEntity').new.jinit_InitInfoEntity_0().createTable_0());
            $stringBuffer.append_1(JR.c('org::allbinary::data::tables::log::LogTableEntityFactory').getInstance_0().getLogTableEntityInstance_0().createTable_0());
            $stringBuffer.append_1(JR.c('org::allbinary::data::tables::staticpages::StaticPagesEntityFactory').getInstance_0().getStaticPagesEntityInstance_0().createTable_0());
            $stringBuffer.append_1(JR.c('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder').getInstance_0().createTable_0());
            $!jf_logUtil.putF_3((JR.str(self.jf_ADD_TABLES_RESULTS_LABEL) ~ JR.s($stringBuffer.toString_0())), self, self.jf_METHOD_ADD_TABLES);
            return True;
            CATCH { default {
                my $jcaughtN79321 = JR.caught($_);
                if (JR.instanceOf($jcaughtN79321, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN79321;
            $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_METHOD_ADD_TABLES, $e);
            return False;
                } else {
                    JR.throw($jcaughtN79321);
                }
            } }
        }
    }
}


JR.register('org::allbinary::business::installer::InitDbCrypted', org::allbinary::business::installer::InitDbCrypted);

