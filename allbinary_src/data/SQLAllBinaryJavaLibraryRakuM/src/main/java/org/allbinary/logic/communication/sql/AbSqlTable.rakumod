# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::sql::AbSqlBasic;
my $jci_AbSqlTable;

class org::allbinary::logic::communication::sql::AbSqlTable is org::allbinary::logic::communication::sql::AbSqlBasic {
    has $.jf_logUtil is rw = Any;
    has $.jf_tableName is rw = Any;
    has $.jf_METHOD_CREATED_TABLE is rw = Any;
    has $.jf_METHOD_DROP_TABLE is rw = Any;
    has $.jf_TABLE_CREATION_SUCCESS is rw = Any;
    has $.jf_DROPPED_SUCCESS is rw = Any;

    submethod TWEAK() { $jci_AbSqlTable or org::allbinary::logic::communication::sql::AbSqlTable.jclinit; }

    method jclinit() {
        return if $jci_AbSqlTable;
        $jci_AbSqlTable = True;
        org::allbinary::logic::communication::sql::AbSqlBasic.jclinit;
    }

    method initFields_AbSqlTable() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_METHOD_CREATED_TABLE = 'createTable()';
        $!jf_METHOD_DROP_TABLE = 'dropTable()';
        $!jf_TABLE_CREATION_SUCCESS = 'Table Creation Successful: ';
        $!jf_DROPPED_SUCCESS = ' Dropped Successfully';
        self;
    }
    method jinit_AbSqlTable_1($databaseConnectionInfoInterface is copy) {
        self.jinit_AbSqlBasic_1($databaseConnectionInfoInterface);
        self.initFields_AbSqlTable();
        self;
    }
    method setTableName_1($tableName is copy) {
        $!jf_tableName = $tableName;
    }
    method getTableName_0() {
        return $!jf_tableName;
    }
    method createTable_1($data is copy) {
        {
            self.executeSQLStatement_1($data);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3((JR.s((JR.s((JR.s($!jf_TABLE_CREATION_SUCCESS) ~ JR.s($!jf_tableName))) ~ JR.s(' with statement: '))) ~ JR.s($data)), self, $!jf_METHOD_CREATED_TABLE);
            }
            return (JR.s($!jf_tableName) ~ JR.s(self.jf_sqlStrings.jf_CREATE_RETURN));
            CATCH { default {
                my $jcaughtN70947 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70947, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70947;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                $!jf_logUtil.put_4((JR.s((JR.s((JR.s('Table Creation Failed: ') ~ JR.s($!jf_tableName))) ~ JR.s(' with statement: '))) ~ JR.s($data)), self, $!jf_METHOD_CREATED_TABLE, $e);
            }
            return (JR.s((JR.s('Failed to Create ') ~ JR.s($!jf_tableName))) ~ JR.s(' table.'));
                } else {
                    JR.throw($jcaughtN70947);
                }
            } }
        }
    }
    method dropTable_0() {
        my $sqlStatement = (JR.s(self.jf_sqlStrings.jf_DROP_TABLE) ~ JR.s($!jf_tableName));
        {
            self.executeSQLStatement_1($sqlStatement);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3((JR.str(self.jf_SUCCESS_SQL_STATEMENT) ~ JR.s($sqlStatement)), self, $!jf_METHOD_DROP_TABLE);
            }
            return (JR.s($!jf_tableName) ~ JR.s($!jf_DROPPED_SUCCESS));
            CATCH { default {
                my $jcaughtN71506 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71506, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71506;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                $!jf_logUtil.put_4((JR.str(self.jf_FAILED_SQL_STATEMENT) ~ JR.s($sqlStatement)), self, $!jf_METHOD_DROP_TABLE, $e);
            }
            return (JR.s((JR.s('Failed to Drop ') ~ JR.s($!jf_tableName))) ~ JR.s(' table.'));
                } else {
                    JR.throw($jcaughtN71506);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::communication::sql::AbSqlTable', org::allbinary::logic::communication::sql::AbSqlTable);

