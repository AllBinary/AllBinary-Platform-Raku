# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql
use v6.d;
need JR;
need java::lang::Object;
my $jci_AbSqlBasic;

class org::allbinary::logic::communication::sql::AbSqlBasic is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_sqlConnectionPool is rw = Any;
    has $.jf_databaseConnectionInfoInterface is rw = Any;
    has $.jf_connectAttemptCounter is rw = 0;
    has $.jf_conn is rw = Any;
    has $.jf_stringUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_commonSeps is rw = Any;
    has $.jf_stdUtil is rw = Any;
    has $.jf_sqlTypeStrings is rw = Any;
    has $.jf_sqlStrings is rw = Any;
    has $.jf_INSERT is rw = Any;
    has $.jf_UPDATE is rw = Any;
    has $.jf_FAILED_SQL_STATEMENT is rw = Any;
    has $.jf_SUCCESS_SQL_STATEMENT is rw = Any;
    has $.jf_METHOD_EXECUTED_SQL_STATEMENT is rw = Any;
    has $.jf_METHOD_CREATE is rw = Any;
    has $.jf_DATABASE_CREATED_LABEL is rw = Any;
    has $.jf_DATABASE_CREATION_FAILED_LABEL is rw = Any;
    has $.jf_SQL_CONNECTION_FAILED is rw = Any;
    has $.jf_SQL_CONNECTION_RETRYING is rw = Any;
    has $.jf_SQL_CONNECTION_RETRY is rw = Any;
    has $.jf_METHOD_CREATE_CONNECTION is rw = Any;
    has $.jf_METHOD_INITIALIZE is rw = Any;
    has $.jf_LOAD_JDBC_DRIVER_FAILED_LABEL is rw = Any;

    submethod TWEAK() { $jci_AbSqlBasic or org::allbinary::logic::communication::sql::AbSqlBasic.jclinit; }

    method jclinit() {
        return if $jci_AbSqlBasic;
        $jci_AbSqlBasic = True;
    }

    method initFields_AbSqlBasic() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_sqlConnectionPool = JR.c('org::allbinary::logic::communication::sql::connection::pool::SqlConnectionPool').getInstance_0();
        $!jf_stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        $!jf_stdUtil = JR.c('org::allbinary::logic::StdUtil').getInstance_0();
        $!jf_sqlTypeStrings = JR.c('org::allbinary::logic::communication::sql::SqlTypeStrings').getInstance_0();
        $!jf_sqlStrings = JR.c('org::allbinary::logic::communication::sql::SqlStrings').getInstance_0();
        $!jf_INSERT = 'insert';
        $!jf_UPDATE = 'update';
        $!jf_FAILED_SQL_STATEMENT = "Failed\nSQL Statement: ";
        $!jf_SUCCESS_SQL_STATEMENT = "Success\nSQL Statement: ";
        $!jf_METHOD_EXECUTED_SQL_STATEMENT = 'executedSQLStatement';
        $!jf_METHOD_CREATE = 'create';
        $!jf_DATABASE_CREATED_LABEL = 'Database Created: ';
        $!jf_DATABASE_CREATION_FAILED_LABEL = 'Database Creation Failed: ';
        $!jf_SQL_CONNECTION_FAILED = 'SQL Connection Failed';
        $!jf_SQL_CONNECTION_RETRYING = 'SQL Connection Retrying';
        $!jf_SQL_CONNECTION_RETRY = 'SQL Connection Retry';
        $!jf_METHOD_CREATE_CONNECTION = 'createConnection()';
        $!jf_METHOD_INITIALIZE = 'initialize';
        $!jf_LOAD_JDBC_DRIVER_FAILED_LABEL = 'Load JDBC Driver Failed: ';
        self;
    }
    method jinit_AbSqlBasic_1($databaseConnectionInfoInterface is copy) {
        self.jinit_Object_0();
        self.initFields_AbSqlBasic();
        $!jf_databaseConnectionInfoInterface = $databaseConnectionInfoInterface;
        $!jf_connectAttemptCounter = 0;
        $!jf_conn = Any;
        self;
    }
    method executeSQLStatement_1($statement is copy) {
        {
            self.initialize_0();
            my $stmt = $!jf_conn.createStatement_0();
            $stmt.execute_1($statement);
            my $rset = $stmt.getResultSet_0();
            $stmt.close_0();
            my $tempConnection = $!jf_conn;
            $!jf_conn = Any;
            $!jf_sqlConnectionPool.add_2(self.getDatabaseConnectionInfoInterface_0().getUrl_0(), $tempConnection);
            return $rset;
            CATCH { default {
                my $jcaughtN76133 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76133, JR.c('java::sql::SQLException'))) {
                    my $e = $jcaughtN76133;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                $!jf_logUtil.put_4((JR.s($!jf_FAILED_SQL_STATEMENT) ~ JR.s($statement)), self, $!jf_METHOD_EXECUTED_SQL_STATEMENT, $e);
            }
            $!jf_conn.close_0();
            $!jf_conn = Any;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN76133);
                }
            } }
        }
    }
    method create_1($databaseName is copy) {
        {
            self.executeSQLStatement_1((JR.s($!jf_sqlStrings.jf_CREATE_DATABASE) ~ JR.s($databaseName)));
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3((JR.s($!jf_DATABASE_CREATED_LABEL) ~ JR.s($databaseName)), self, $!jf_METHOD_CREATE);
            }
            return (JR.s($databaseName) ~ JR.s($!jf_sqlStrings.jf_CREATE_RETURN));
            CATCH { default {
                my $jcaughtN76729 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76729, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76729;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                $!jf_logUtil.put_4((JR.s($!jf_DATABASE_CREATION_FAILED_LABEL) ~ JR.s($databaseName)), self, $!jf_METHOD_CREATE, $e);
            }
            return (JR.s($!jf_DATABASE_CREATION_FAILED_LABEL) ~ JR.s($databaseName));
                } else {
                    JR.throw($jcaughtN76729);
                }
            } }
        }
    }
    method createConnection_0() {
        {
            $!jf_conn = $!jf_sqlConnectionPool.get_1(self.getDatabaseConnectionInfoInterface_0().getUrl_0());
            CATCH { default {
                my $jcaughtN77202 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77202, JR.c('java::sql::SQLException'))) {
                    my $se = $jcaughtN77202;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                $!jf_logUtil.put_4($!jf_SQL_CONNECTION_RETRYING, self, $!jf_METHOD_CREATE_CONNECTION, $se);
            }
            {
                JR.c('java::lang::Thread').currentThread_0().sleep_1(2000);
                if (($!jf_connectAttemptCounter < 10)) {
                    JR.inc('INT', $!jf_connectAttemptCounter, 1);
                    self.initialize_0();
                }
                CATCH { default {
                    my $jcaughtN77405 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN77405, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN77405;
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                    $!jf_logUtil.put_4((JR.s($!jf_SQL_CONNECTION_RETRY) ~ JR.s($se.getMessage_0())), self, $!jf_METHOD_CREATE_CONNECTION, $e);
                }
                    } else {
                        JR.throw($jcaughtN77405);
                    }
                } }
            }
                } else {
                    JR.throw($jcaughtN77202);
                }
            } }
        }
    }
    method initialize_0() {
        {
            {;
                {
                    my $loader = JR.c('java::lang::Thread').currentThread_0().getContextClassLoader_0();
                    my $jdbcDriverClass = $loader.loadClass_1(self.getDatabaseConnectionInfoInterface_0().getJdbcDriver_0());
                    $jdbcDriverClass.newInstance_0();
                    CATCH { default {
                        my $jcaughtN77762 = JR.caught($_);
                        if (JR.instanceOf($jcaughtN77762, JR.c('java::lang::Exception'))) {
                            my $e = $jcaughtN77762;
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                        $!jf_logUtil.put_4((JR.s($!jf_LOAD_JDBC_DRIVER_FAILED_LABEL) ~ JR.s(self.getDatabaseConnectionInfoInterface_0().getJdbcDriver_0())), self, $!jf_METHOD_INITIALIZE, $e);
                    }
                        } else {
                            JR.throw($jcaughtN77762);
                        }
                    } }
                }
            }
            self.createConnection_0();
            CATCH { default {
                my $jcaughtN77745 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77745, JR.c('java::lang::Exception'))) {
                    my $se = $jcaughtN77745;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                $!jf_logUtil.put_4($!jf_SQL_CONNECTION_FAILED, self, $!jf_METHOD_INITIALIZE, $se);
            }
                } else {
                    JR.throw($jcaughtN77745);
                }
            } }
        }
    }
    method getDatabaseConnectionInfoInterface_0() {
        return $!jf_databaseConnectionInfoInterface;
    }
    method setDatabaseConnectionInfoInterface_1($databaseConnectionInfoInterface is copy) {
        $!jf_databaseConnectionInfoInterface = $databaseConnectionInfoInterface;
    }
}


JR.register('org::allbinary::logic::communication::sql::AbSqlBasic', org::allbinary::logic::communication::sql::AbSqlBasic);

