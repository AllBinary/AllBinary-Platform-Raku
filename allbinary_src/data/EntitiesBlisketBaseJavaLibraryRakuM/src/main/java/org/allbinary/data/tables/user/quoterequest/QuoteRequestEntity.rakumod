# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.quoterequest
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::sql::AbSqlBean;
need org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityInterface;
my $jci_QuoteRequestEntity;

class org::allbinary::data::tables::user::quoterequest::QuoteRequestEntity is org::allbinary::logic::communication::sql::AbSqlBean does org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_tableName is rw = Any;

    submethod TWEAK() { $jci_QuoteRequestEntity or org::allbinary::data::tables::user::quoterequest::QuoteRequestEntity.jclinit; }

    method jclinit() {
        return if $jci_QuoteRequestEntity;
        $jci_QuoteRequestEntity = True;
        org::allbinary::logic::communication::sql::AbSqlBean.jclinit;
    }

    method initFields_QuoteRequestEntity() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_tableName = 'quoterequest';
        self;
    }
    method jinit_QuoteRequestEntity_0() {
        self.jinit_AbSqlBean_1(JR.c('org::allbinary::business::init::db::UserDbInitInfo').new.jinit_UserDbInitInfo_0());
        self.initFields_QuoteRequestEntity();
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
                my $jcaughtN73353 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73353, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73353;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_INSERT, $e);
            }
                } else {
                    JR.throw($jcaughtN73353);
                }
            } }
        }
    }
    method get_2($userName is copy, $id is copy) {
        my $row = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $row.put_2(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME, $userName);
        $row.put_2(JR.c('org::allbinary::business::quoterequest::QuoteRequestData').getInstance_0().jf_ID, JR.c('java::lang::Integer').toString_1($id));
        my $quoteRequestHashMap = self.org::allbinary::logic::communication::sql::AbSqlBean::getRow_1($row);
        if ((($quoteRequestHashMap).defined)) {
            return JR.c('org::allbinary::business::user::quoterequest::QuoteRequest').new.jinit_QuoteRequest_1($quoteRequestHashMap);
        } else {
            return Any;
        }
    }
    method getIds_1($userName is copy) {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::getColumnWhere_3(JR.c('org::allbinary::business::quoterequest::QuoteRequestData').getInstance_0().jf_ID, JR.c('org::allbinary::business::user::UserData').jsget_USERNAME, $userName);
    }
    method deleteWhere_2($key is copy, $value is copy) {
        {
            self.org::allbinary::logic::communication::sql::AbSqlBean::deleteWhere_2($key, $value);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, 'deleteWhere');
            }
            CATCH { default {
                my $jcaughtN74189 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74189, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74189;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'deleteWhere', $e);
            }
                } else {
                    JR.throw($jcaughtN74189);
                }
            } }
        }
    }
    method createTableStatement_0() {
        my $quoteRequestData = JR.c('org::allbinary::business::quoterequest::QuoteRequestData').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_CREATE_TABLE).append_1($!jf_tableName).append_1(self.jf_sqlStrings.jf_START);
        $stringBuffer.append_1($quoteRequestData.jf_ID).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($quoteRequestData.jf_PROJECT_INFO);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_BLOB_NOT_NULL);
        $stringBuffer.append_1($quoteRequestData.jf_CUSTOMER_COMMENTS);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_BLOB_NOT_NULL);
        $stringBuffer.append_1($quoteRequestData.jf_BUDGET);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_BLOB_NOT_NULL);
        $stringBuffer.append_1($quoteRequestData.jf_TIMEFRAME);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_BLOB_NOT_NULL);
        $stringBuffer.append_1($quoteRequestData.jf_COMMENTS);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_BLOB_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_TIMECREATED);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_PRIMARY_KEY);
        $stringBuffer.append_1($quoteRequestData.jf_ID);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_END);
        return $stringBuffer.toString_0();
    }
    method createTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::createTable_1(self.createTableStatement_0());
    }
    method dropTable_0() {
        my $result = JR.newString(self.org::allbinary::logic::communication::sql::AbSqlBean::dropTable_0());
        return $result;
    }
    method update_2($userName is copy, $updatedValues is copy) {
        self.org::allbinary::logic::communication::sql::AbSqlBean::updateWhere_3(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME, $userName, $updatedValues);
    }
}


JR.register('org::allbinary::data::tables::user::quoterequest::QuoteRequestEntity', org::allbinary::data::tables::user::quoterequest::QuoteRequestEntity);

