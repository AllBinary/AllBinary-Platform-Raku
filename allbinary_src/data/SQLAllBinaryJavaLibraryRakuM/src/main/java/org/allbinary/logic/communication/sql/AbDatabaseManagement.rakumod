# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::sql::AbSqlBean;
my $jci_AbDatabaseManagement;

class org::allbinary::logic::communication::sql::AbDatabaseManagement is org::allbinary::logic::communication::sql::AbSqlBean {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_sqlCommandLog is rw = Any;
    has $.jf_GRANT_ALL is rw = Any;
    has $.jf_DOT_STAR is rw = Any;
    has $.jf_TO is rw = Any;
    has $.jf_AT_LOCALHOST is rw = Any;
    has $.jf_IDENTIFIED_BY is rw = Any;
    has $.jf_WITH_GRANT_OPTION is rw = Any;
    has $.jf_FAILED is rw = Any;
    has $.jf_GET_HOST_NAME is rw = Any;
    has $.jf_METHOD_ADD_USER is rw = Any;
    has $.jf_METHOD_ADD_USERS is rw = Any;
    has $.jf_METHOD_ADD_DB is rw = Any;
    has $.jf_METHOD_ADD_DATABASES is rw = Any;
    has $.jf_METHOD_ADD_TABLES is rw = Any;
    has $.jf_UNABLE_TO_CREATE_USER is rw = Any;
    has $.jf_UNABLE_TO_CREATE_DATABASE is rw = Any;
    has $.jf_UNABLE_TO_CREATE_TABLES is rw = Any;
    has $.jf_ADD_TABLES_RESULTS_LABEL is rw = Any;

    submethod TWEAK() { $jci_AbDatabaseManagement or org::allbinary::logic::communication::sql::AbDatabaseManagement.jclinit; }

    method jclinit() {
        return if $jci_AbDatabaseManagement;
        $jci_AbDatabaseManagement = True;
        org::allbinary::logic::communication::sql::AbSqlBean.jclinit;
    }

    method initFields_AbDatabaseManagement() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_sqlCommandLog = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $!jf_GRANT_ALL = 'GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON ';
        $!jf_DOT_STAR = '.*';
        $!jf_TO = ' TO ';
        $!jf_AT_LOCALHOST = '@localhost';
        $!jf_IDENTIFIED_BY = ' IDENTIFIED BY \'';
        $!jf_WITH_GRANT_OPTION = '\' WITH GRANT OPTION';
        $!jf_FAILED = 'Failed';
        $!jf_GET_HOST_NAME = 'getHostName()';
        $!jf_METHOD_ADD_USER = 'addUser()';
        $!jf_METHOD_ADD_USERS = 'addUsers()';
        $!jf_METHOD_ADD_DB = 'addDb()';
        $!jf_METHOD_ADD_DATABASES = 'addDatabases()';
        $!jf_METHOD_ADD_TABLES = 'addTables()';
        $!jf_UNABLE_TO_CREATE_USER = 'Unable to Create User: ';
        $!jf_UNABLE_TO_CREATE_DATABASE = 'Unable to Create Database: ';
        $!jf_UNABLE_TO_CREATE_TABLES = 'Unable to Create Tables';
        $!jf_ADD_TABLES_RESULTS_LABEL = 'Add Table Results: ';
        self;
    }
    multi method jinit_AbDatabaseManagement_1($databaseConnectionInfoInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::init::db::DatabaseConnectionInfoInterface')) }) {
        self.jinit_AbSqlBean_1($databaseConnectionInfoInterface);
        self.initFields_AbDatabaseManagement();
        self;
    }
    multi method jinit_AbDatabaseManagement_1($connectionInfo is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::init::db::DbConnectionInfo')) }) {
        self.jinit_AbSqlBean_1($connectionInfo);
        self.initFields_AbDatabaseManagement();
        self;
    }
    method getHostName_0() {
        {
            my $addr = JR.c('java::net::InetAddress').getLocalHost_0();
            return $addr.getHostName_0();
            CATCH { default {
                my $jcaughtN71333 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71333, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71333;
            $!jf_logUtil.put_4($!jf_FAILED, self, $!jf_GET_HOST_NAME, $e);
            return Any;
                } else {
                    JR.throw($jcaughtN71333);
                }
            } }
        }
    }
    method addDbUser_4($hostName is copy, $db is copy, $userName is copy, $password is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($!jf_GRANT_ALL);
        $stringBuffer.append_1($db);
        $stringBuffer.append_1($!jf_DOT_STAR);
        $stringBuffer.append_1($!jf_TO);
        $stringBuffer.append_1($userName);
        $stringBuffer.append_1($hostName);
        $stringBuffer.append_1($!jf_IDENTIFIED_BY);
        $stringBuffer.append_1($password);
        $stringBuffer.append_1($!jf_WITH_GRANT_OPTION);
        my $sqlStatement = $stringBuffer.toString_0();
        $!jf_sqlCommandLog.append_1($sqlStatement);
        $!jf_sqlCommandLog.append_1(self.jf_commonSeps.jf_NEW_LINE);
        self.org::allbinary::logic::communication::sql::AbSqlBean::executeSQLStatement_1($sqlStatement);
        return True;
    }
    method addDbUser_3($db is copy, $userName is copy, $password is copy) {
        {
            self.addDbUser_4($!jf_AT_LOCALHOST, $db, $userName, $password);
            my $hostName = self.getHostName_0();
            if ((($hostName).defined)) {
                self.addDbUser_4($hostName, $db, $userName, $password);
            }
            return True;
            CATCH { default {
                my $jcaughtN72135 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72135, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72135;
            $!jf_logUtil.put_4((JR.s($!jf_UNABLE_TO_CREATE_USER) ~ JR.s($userName)), self, $!jf_METHOD_ADD_USER, $e);
            return False;
                } else {
                    JR.throw($jcaughtN72135);
                }
            } }
        }
    }
    method addDb_1($db is copy) {
        {
            my $sqlStatement = (JR.s(self.jf_sqlStrings.jf_CREATE_DATABASE) ~ JR.s($db));
            $!jf_sqlCommandLog.append_1($sqlStatement);
            $!jf_sqlCommandLog.append_1(self.jf_commonSeps.jf_NEW_LINE);
            self.org::allbinary::logic::communication::sql::AbSqlBean::executeSQLStatement_1($sqlStatement);
            return True;
            CATCH { default {
                my $jcaughtN72513 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72513, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72513;
            $!jf_logUtil.put_4((JR.s($!jf_UNABLE_TO_CREATE_DATABASE) ~ JR.s($db)), self, $!jf_METHOD_ADD_DB, $e);
            return False;
                } else {
                    JR.throw($jcaughtN72513);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::communication::sql::AbDatabaseManagement', org::allbinary::logic::communication::sql::AbDatabaseManagement);

