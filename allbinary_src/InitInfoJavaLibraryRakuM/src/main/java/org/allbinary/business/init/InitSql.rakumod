# Generated Code Do Not Modify
# package org.allbinary.business.init
use v6.d;
need JR;
need java::lang::Object;
my $jci_InitSql;

class org::allbinary::business::init::InitSql is java::lang::Object {
    has $.jf_stringUtil is rw = Any;
    has $.jf_commonSeps is rw = Any;
    has $.jf_sqlTypeStrings is rw = Any;
    has $.jf_sqlStrings is rw = Any;
    has $.jf_stdUtil is rw = Any;
    has $.jf_INSERT is rw = Any;
    has $.jf_UPDATE is rw = Any;
    has $.jf_databaseConnectionInfoInterface is rw = Any;
    has $.jf_userid is rw = Any;
    has $.jf_password is rw = Any;
    has $.jf_tableName is rw = Any;
    has $.jf_conn is rw = Any;
    has $.jf_useridAndPassword is rw = False;
    has $.jf_SUCCESS_SQL_STATEMENT is rw = Any;
    has $.jf_FAILED_SQL_STATEMENT is rw = Any;
    has $.jf_INIT_SQL is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_EQUAL_QUOTE is rw = Any;
    has $.jf_METHOD_GET_ROW is rw = Any;
    has $.jf_METHOD_UPDATE_WHERE is rw = Any;
    has $.jf_ROW_VALUE_LABEL is rw = Any;
    has $.jf_NO_RESULTS_IN_RESULT_SET is rw = Any;
    has $.jf_INSERT_END is rw = Any;

    submethod TWEAK() { $jci_InitSql or org::allbinary::business::init::InitSql.jclinit; }

    method jclinit() {
        return if $jci_InitSql;
        $jci_InitSql = True;
    }

    method initFields_InitSql() {
        $!jf_stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        $!jf_commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        $!jf_sqlTypeStrings = JR.c('org::allbinary::logic::communication::sql::SqlTypeStrings').getInstance_0();
        $!jf_sqlStrings = JR.c('org::allbinary::logic::communication::sql::SqlStrings').getInstance_0();
        $!jf_stdUtil = JR.c('org::allbinary::logic::StdUtil').getInstance_0();
        $!jf_INSERT = 'insert';
        $!jf_UPDATE = 'update';
        $!jf_SUCCESS_SQL_STATEMENT = "Success\nSQL Statement: ";
        $!jf_FAILED_SQL_STATEMENT = "Failed\nSQL Statement: ";
        $!jf_INIT_SQL = 'InitSql';
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_EQUAL_QUOTE = "=\"";
        $!jf_METHOD_GET_ROW = 'getRow()';
        $!jf_METHOD_UPDATE_WHERE = 'updateWhere()';
        $!jf_ROW_VALUE_LABEL = 'Row Value: ';
        $!jf_NO_RESULTS_IN_RESULT_SET = 'No Results in ResultSet';
        $!jf_INSERT_END = '\')';
        self;
    }
    method jinit_InitSql_1($databaseConnectionInfoInterface is copy) {
        self.jinit_Object_0();
        self.initFields_InitSql();
        self.setDatabaseConnectionInfoInterface_1($databaseConnectionInfoInterface);
        self;
    }
    method setTable_1($tableName is copy) {
        $!jf_tableName = $tableName;
    }
    method setDatabaseConnectionInfoInterface_1($databaseConnectionInfoInterface is copy) {
        $!jf_databaseConnectionInfoInterface = $databaseConnectionInfoInterface;
    }
    method createTable_1($tableData is copy) {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Creating Table: ');
            $stringBuffer.append_1($tableData);
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3($stringBuffer.toString_0(), $!jf_INIT_SQL, 'createTable()');
            self.executeSQLStatement_1($tableData);
            return True;
            CATCH { default {
                my $jcaughtN75521 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75521, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75521;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4($!jf_commonStrings.jf_EXCEPTION, $!jf_INIT_SQL, 'createTable()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN75521);
                }
            } }
        }
    }
    method dropTable_0() {
        my $sqlStatement = (JR.s($!jf_sqlStrings.jf_DROP_TABLE) ~ JR.s($!jf_tableName));
        {
            self.executeSQLStatement_1($sqlStatement);
            return True;
            CATCH { default {
                my $jcaughtN75992 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75992, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75992;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4($!jf_commonStrings.jf_EXCEPTION, $!jf_INIT_SQL, 'dropTables()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN75992);
                }
            } }
        }
    }
    method getRow_1($keysAndValues is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($!jf_sqlStrings.jf_SELECT_ALL_FROM);
        $stringBuffer.append_1($!jf_tableName);
        $stringBuffer.append_1($!jf_sqlStrings.jf_WHERE);
        {
            my $result = Any;
            my $set = $keysAndValues.keySet_0();
            my $keyArray = $set.toArray_0();
            my $size = $keyArray.elems;
            {
                my $i = 0;
                loop (; ($i < $size); JR.inc('INT', $i, 1)) {
                my $key = $keyArray[$i];
                my $value = JR.newString($keysAndValues.get_1($key));
                $stringBuffer.append_1($key);
                $stringBuffer.append_1($!jf_sqlStrings.jf_EQUAL_QUOTE);
                $stringBuffer.append_1(self.getValue_1($value));
                $stringBuffer.append_1($!jf_sqlStrings.jf_CLOSE_QUOTE);
                if (($i < JR.i32($size - 1))) {
                    $stringBuffer.append_1($!jf_sqlStrings.jf_AND);
                }
            }
            }
            my $sqlStatement = $stringBuffer.toString_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3((JR.s($!jf_sqlStrings.jf_SQL_STATEMENT_LABEL) ~ JR.s($sqlStatement)), $!jf_INIT_SQL, $!jf_METHOD_GET_ROW);
            }
            my $rset = self.executeSQLStatement_1($sqlStatement);
            my $resultSetMetaData = $rset.getMetaData_0();
            while ($rset.next_0()) {
                $result = $!jf_stdUtil.createHashMap_0();
                my $columnCount = $resultSetMetaData.getColumnCount_0();
                {
                    my $index = 1;
                    loop (; ($index <= $columnCount); JR.inc('INT', $index, 1)) {
                    my $columnName = $resultSetMetaData.getColumnName_1($index);
                    my $field = $rset.getString_1($columnName);
                    $result.put_2($columnName, $field);
                }
                }
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                    JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3((JR.s($!jf_ROW_VALUE_LABEL) ~ JR.s($result.toString_0())), $!jf_INIT_SQL, $!jf_METHOD_GET_ROW);
                }
                return $result;
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3($!jf_NO_RESULTS_IN_RESULT_SET, $!jf_INIT_SQL, $!jf_METHOD_GET_ROW);
            }
            return Any;
            CATCH { default {
                my $jcaughtN76383 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76383, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76383;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4((JR.s($!jf_FAILED_SQL_STATEMENT) ~ JR.str($stringBuffer)), $!jf_INIT_SQL, $!jf_METHOD_GET_ROW, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN76383);
                }
            } }
        }
    }
    method updateWhere_3($key is copy, $value is copy, $updatedKeyValuePairs is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($!jf_sqlStrings.jf_UPDATE);
        $stringBuffer.append_1($!jf_tableName);
        $stringBuffer.append_1($!jf_sqlStrings.jf_SET);
        {
            my $columnArray = $updatedKeyValuePairs.keySet_0().toArray_0();
            my $size = $columnArray.elems;
            {
                my $i = 0;
                loop (; ($i < $size); JR.inc('INT', $i, 1)) {
                my $columnName = $columnArray[$i].toString_0();
                $stringBuffer.append_1($!jf_commonSeps.jf_SPACE);
                $stringBuffer.append_1($columnName);
                $stringBuffer.append_1($!jf_EQUAL_QUOTE);
                my $columnValue = $updatedKeyValuePairs.get_1($columnName);
                if ((!($columnValue).defined)) {
                    $columnValue = $!jf_stringUtil.jf_EMPTY_STRING;
                } else {
                }
                $stringBuffer.append_1(self.getValue_1($columnValue));
                $stringBuffer.append_1($!jf_sqlStrings.jf_CLOSE_QUOTE);
                if (($i < JR.i32($size - 1))) {
                    $stringBuffer.append_1($!jf_commonSeps.jf_COMMA);
                }
            }
            }
            $stringBuffer.append_1($!jf_sqlStrings.jf_WHERE);
            $stringBuffer.append_1($key);
            $stringBuffer.append_1($!jf_sqlStrings.jf_EQUAL_QUOTE);
            $stringBuffer.append_1(self.getValue_1($value));
            $stringBuffer.append_1($!jf_sqlStrings.jf_CLOSE_QUOTE);
            my $sqlStatement = $stringBuffer.toString_0();
            self.executeSQLStatement_1($sqlStatement);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3((JR.s($!jf_SUCCESS_SQL_STATEMENT) ~ JR.s($sqlStatement)), $!jf_INIT_SQL, $!jf_METHOD_UPDATE_WHERE);
            }
            CATCH { default {
                my $jcaughtN78269 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78269, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78269;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4((JR.s($!jf_FAILED_SQL_STATEMENT) ~ JR.str($stringBuffer)), $!jf_INIT_SQL, $!jf_METHOD_UPDATE_WHERE, $e);
            }
                } else {
                    JR.throw($jcaughtN78269);
                }
            } }
        }
    }
    method insert_1($values is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($!jf_sqlStrings.jf_INSERT_INTO);
        $stringBuffer.append_1($!jf_tableName);
        $stringBuffer.append_1($!jf_sqlStrings.jf_VALUES);
        {
            my $size = $values.size_0();
            {
                my $i = 0;
                loop (; ($i < JR.i32($size - 1)); JR.inc('INT', $i, 1)) {
                my $value = self.getValue_1($values.get_1($i));
                $stringBuffer.append_1($value);
                $stringBuffer.append_1($!jf_sqlStrings.jf_SINGLE_QUOTE_COMMA_SEP);
            }
            }
            my $value = self.getValue_1($values.get_1(JR.i32($values.size_0() - 1)));
            $stringBuffer.append_1($value);
            $stringBuffer.append_1($!jf_INSERT_END);
            my $sqlStatement = $stringBuffer.toString_0();
            self.executeSQLStatement_1($sqlStatement);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3((JR.s($!jf_SUCCESS_SQL_STATEMENT) ~ JR.s($sqlStatement)), $!jf_INIT_SQL, $!jf_INSERT);
            }
            CATCH { default {
                my $jcaughtN79726 = JR.caught($_);
                if (JR.instanceOf($jcaughtN79726, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN79726;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4((JR.s($!jf_FAILED_SQL_STATEMENT) ~ JR.s($stringBuffer.toString_0())), $!jf_INIT_SQL, $!jf_INSERT, $e);
            }
                } else {
                    JR.throw($jcaughtN79726);
                }
            } }
        }
    }
    method getValue_1($value is copy) {
        if (JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($value)) {
            return $!jf_stringUtil.jf_EMPTY_STRING;
        } else {
            return $value;
        }
    }
    method executeSQLStatement_1($statement is copy) {
        {
            if ((!($!jf_conn).defined)) {
                self.initialize_0();
            }
            my $stmt = $!jf_conn.createStatement_0();
            $stmt.execute_1($statement);
            my $rset = $stmt.getResultSet_0();
            $stmt.close_0();
            return $rset;
            CATCH { default {
                my $jcaughtN80762 = JR.caught($_);
                if (JR.instanceOf($jcaughtN80762, JR.c('java::sql::SQLException'))) {
                    my $e = $jcaughtN80762;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4($!jf_commonStrings.jf_EXCEPTION, $!jf_INIT_SQL, 'executeSQLStatement()', $e);
            }
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN80762, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN80762;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4($!jf_commonStrings.jf_EXCEPTION, $!jf_INIT_SQL, 'executeSQLStatement()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN80762);
                }
            } }
        }
    }
    method createConnection_0() {
        {
            if (($!jf_useridAndPassword == True)) {
                $!jf_conn = JR.c('java::sql::DriverManager').getConnection_3($!jf_databaseConnectionInfoInterface.getUrl_0(), $!jf_userid, $!jf_password);
            } else {
                $!jf_conn = JR.c('java::sql::DriverManager').getConnection_1($!jf_databaseConnectionInfoInterface.getUrl_0());
            }
            CATCH { default {
                my $jcaughtN81374 = JR.caught($_);
                if (JR.instanceOf($jcaughtN81374, JR.c('java::sql::SQLException'))) {
                    my $se = $jcaughtN81374;
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4($!jf_commonStrings.jf_EXCEPTION, $!jf_INIT_SQL, 'createConnection()', $se);
            JR.throw($se);
                } else {
                    JR.throw($jcaughtN81374);
                }
            } }
        }
    }
    method initialize_0() {
        {
            {
                my $jdbcDriver = $!jf_databaseConnectionInfoInterface.getJdbcDriver_0();
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Loading DbConnnectionInfo: ').append_1(JR.getClass($!jf_databaseConnectionInfoInterface).getName_0()).append_1(' Driver: ').append_1($jdbcDriver).toString_0(), $!jf_INIT_SQL, 'initialize()');
                JR.c('java::lang::Class').forName_1($jdbcDriver).newInstance_0();
                CATCH { default {
                    my $jcaughtN81710 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN81710, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN81710;
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                    JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4((JR.s('LoadDriver Failed: ') ~ JR.s($!jf_databaseConnectionInfoInterface.getJdbcDriver_0())), $!jf_INIT_SQL, 'initialize()', $e);
                }
                JR.throw($e);
                    } else {
                        JR.throw($jcaughtN81710);
                    }
                } }
            }
            if (((!($!jf_userid).defined) && (!($!jf_password).defined))) {
                $!jf_useridAndPassword = True;
            }
            self.createConnection_0();
            CATCH { default {
                my $jcaughtN81702 = JR.caught($_);
                if (JR.instanceOf($jcaughtN81702, JR.c('java::lang::Exception'))) {
                    my $se = $jcaughtN81702;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4($!jf_commonStrings.jf_EXCEPTION, $!jf_INIT_SQL, 'initialize()', $se);
            }
            JR.throw($se);
                } else {
                    JR.throw($jcaughtN81702);
                }
            } }
        }
    }
    method getDatabaseConnectionInfoInterface_0() {
        return $!jf_databaseConnectionInfoInterface;
    }
}


JR.register('org::allbinary::business::init::InitSql', org::allbinary::business::init::InitSql);

