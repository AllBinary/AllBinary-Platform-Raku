# Generated Code Do Not Modify
# package org.allbinary.business.init
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::init::InitSql;
my $jci_InitInfoEntity;

class org::allbinary::business::init::InitInfoEntity is org::allbinary::business::init::InitSql {
    has $.jf_NAME is rw = Any;
    has $.jf_NOTHING is rw = Any;
    has $.jf_tableName is rw = Any;
    has $.jf_tableData is rw = Any;
    has $.jf_NOT_IN_DB is rw = Any;
    has $.jf_METHOD_GET is rw = Any;
    has $.jf_METHOD_IS is rw = Any;
    has $.jf_METHOD_ADD is rw = Any;
    has $.jf_CREATED_SUCCESS is rw = Any;
    has $.jf_FAILED_TO_CREATE is rw = Any;

    submethod TWEAK() { $jci_InitInfoEntity or org::allbinary::business::init::InitInfoEntity.jclinit; }

    method jclinit() {
        return if $jci_InitInfoEntity;
        $jci_InitInfoEntity = True;
        org::allbinary::business::init::InitSql.jclinit;
    }

    method initFields_InitInfoEntity() {
        $!jf_NAME = 'InitInfoEntity';
        $!jf_NOTHING = 'NOTHING';
        $!jf_tableName = 'initdata';
        $!jf_NOT_IN_DB = 'Not In DB';
        $!jf_METHOD_GET = 'get()';
        $!jf_METHOD_IS = 'is()';
        $!jf_METHOD_ADD = 'add()';
        $!jf_CREATED_SUCCESS = ' Created Successfully';
        $!jf_FAILED_TO_CREATE = 'Failed to create ';
        self;
    }
    method jinit_InitInfoEntity_0() {
        self.jinit_InitSql_1(JR.c('org::allbinary::business::init::db::UserDbInitInfo').new.jinit_UserDbInitInfo_0());
        self.initFields_InitInfoEntity();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_CREATE_TABLE);
        $stringBuffer.append_1($!jf_tableName);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_START);
        $stringBuffer.append_1($!jf_NOTHING);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::init::InitInfo').getInstance_0().jf_TESTING);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::init::InitInfo').getInstance_0().jf_TESTHTMLPATH);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::init::InitInfo').getInstance_0().jf_MAINPATH);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_PRIMARY_KEY);
        $stringBuffer.append_1($!jf_NOTHING);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_END);
        $!jf_tableData = $stringBuffer.toString_0();
        self.setTable_1($!jf_tableName);
        self;
    }
    method get_0() {
        {
            my $keyAndValue = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            $keyAndValue.put_2($!jf_NOTHING, $!jf_NOTHING);
            my $hashMap = self.getRow_1($keyAndValue);
            if ((($hashMap).defined)) {
                JR.c('org::allbinary::business::init::InitInfo').getInstance_0().set_1($hashMap);
                return True;
            } else {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRELOADER)) {
                    JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3($!jf_NOT_IN_DB, $!jf_NAME, $!jf_METHOD_GET);
                }
                return False;
            }
            CATCH { default {
                my $jcaughtN72936 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72936, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72936;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRELOADERERROR)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4(self.jf_commonStrings.jf_EXCEPTION, $!jf_NAME, $!jf_METHOD_GET, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN72936);
                }
            } }
        }
    }
    method is_0() {
        {
            my $keyAndValue = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            $keyAndValue.put_2($!jf_NOTHING, $!jf_NOTHING);
            my $hashMap = self.getRow_1($keyAndValue);
            if ((($hashMap).defined)) {
                return True;
            } else {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRELOADER)) {
                    JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3($!jf_NOT_IN_DB, $!jf_NAME, $!jf_METHOD_IS);
                }
                return False;
            }
            CATCH { default {
                my $jcaughtN73492 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73492, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73492;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRELOADERERROR)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4(self.jf_commonStrings.jf_EXCEPTION, $!jf_NAME, $!jf_METHOD_IS, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN73492);
                }
            } }
        }
    }
    method update_0() {
        self.updateWhere_3($!jf_NOTHING, $!jf_NOTHING, JR.c('org::allbinary::business::init::InitInfo').getInstance_0().toHashMap_0());
    }
    method add_0() {
        {
            my $values = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $values.add_1($!jf_NOTHING);
            $values.add_1(JR.c('org::allbinary::business::init::InitInfo').getInstance_0().getTesting_0());
            $values.add_1(JR.c('org::allbinary::business::init::InitInfo').getInstance_0().getTestHtmlPath_0());
            $values.add_1(JR.c('org::allbinary::business::init::InitInfo').getInstance_0().getMainPath_0());
            self.insert_1($values);
            CATCH { default {
                my $jcaughtN74092 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74092, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74092;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRELOADERERROR)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4(self.jf_commonStrings.jf_EXCEPTION, $!jf_NAME, $!jf_METHOD_ADD, $e);
            }
                } else {
                    JR.throw($jcaughtN74092);
                }
            } }
        }
    }
    method createTable_0() {
        if (self.org::allbinary::business::init::InitSql::createTable_1($!jf_tableData)) {
            return (JR.s($!jf_tableName) ~ JR.s($!jf_CREATED_SUCCESS));
        } else {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1($!jf_FAILED_TO_CREATE);
            $stringBuffer.append_1($!jf_tableData);
            $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_EXTENSION_SEP);
            return $stringBuffer.toString_0();
        }
    }
}


JR.register('org::allbinary::business::init::InitInfoEntity', org::allbinary::business::init::InitInfoEntity);

