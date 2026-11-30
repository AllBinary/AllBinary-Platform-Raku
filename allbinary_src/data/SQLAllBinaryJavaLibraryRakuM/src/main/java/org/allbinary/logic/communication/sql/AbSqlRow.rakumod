# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::sql::AbSqlColumn;
my $jci_AbSqlRow;

class org::allbinary::logic::communication::sql::AbSqlRow is org::allbinary::logic::communication::sql::AbSqlColumn {
    has $.jf_logUtil is rw = Any;
    has $.jf_EQUAL_QUOTE is rw = Any;
    has $.jf_ESCAPE_QUOTES is rw = Any;
    has $.jf_GET_ROW is rw = Any;
    has $.jf_METHOD_GET_ROW is rw = Any;
    has $.jf_METHOD_GET_ROWS is rw = Any;
    has $.jf_METHOD_GET_ALL_ROWS is rw = Any;
    has $.jf_METHOD_UPDATE_WHERE is rw = Any;
    has $.jf_METHOD_GET_ROWS_WHERE_BETWEEN is rw = Any;
    has $.jf_METHOD_DELETE_WHERE is rw = Any;
    has $.jf_ROW_VALUE_LABEL is rw = Any;
    has $.jf_ROW_VALUES_LABEL is rw = Any;
    has $.jf_NO_RESULTS_IN_RESULT_SET is rw = Any;
    has $.jf_COLUMN_NAME_LABEL is rw = Any;
    has $.jf_INSERT_END is rw = Any;

    submethod TWEAK() { $jci_AbSqlRow or org::allbinary::logic::communication::sql::AbSqlRow.jclinit; }

    method jclinit() {
        return if $jci_AbSqlRow;
        $jci_AbSqlRow = True;
        org::allbinary::logic::communication::sql::AbSqlColumn.jclinit;
    }

    method initFields_AbSqlRow() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_EQUAL_QUOTE = "=\"";
        $!jf_ESCAPE_QUOTES = "\\\"";
        $!jf_GET_ROW = 'Row Value: ';
        $!jf_METHOD_GET_ROW = 'getRow()';
        $!jf_METHOD_GET_ROWS = 'getRows()';
        $!jf_METHOD_GET_ALL_ROWS = 'getAllRows()';
        $!jf_METHOD_UPDATE_WHERE = 'updateWhere()';
        $!jf_METHOD_GET_ROWS_WHERE_BETWEEN = 'getRowsWhereBetween()';
        $!jf_METHOD_DELETE_WHERE = 'deleteWhere()';
        $!jf_ROW_VALUE_LABEL = 'Row Value: ';
        $!jf_ROW_VALUES_LABEL = 'Row Values: ';
        $!jf_NO_RESULTS_IN_RESULT_SET = 'No Results in ResultSet';
        $!jf_COLUMN_NAME_LABEL = 'columnName: ';
        $!jf_INSERT_END = '\')';
        self;
    }
    method jinit_AbSqlRow_1($databaseConnectionInfoInterface is copy) {
        self.jinit_AbSqlColumn_1($databaseConnectionInfoInterface);
        self.initFields_AbSqlRow();
        self;
    }
    method getValue_1($value is copy) {
        if (JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($value)) {
            return self.jf_stringUtil.jf_EMPTY_STRING;
        } else {
            return $value;
        }
    }
    method updateWhere_3($key is copy, $value is copy, $updatedKeyValuePairs is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_UPDATE);
        $stringBuffer.append_1(self.getTableName_0());
        $stringBuffer.append_1(self.jf_sqlStrings.jf_SET);
        {
            my $keyArray = $updatedKeyValuePairs.keySet_0().toArray_0();
            my $size = $keyArray.elems;
            {
                my $i = 0;
                loop (; ($i < $size); JR.inc('INT', $i, 1)) {
                my $columnName = $keyArray[$i].toString_0();
                $stringBuffer.append_1(self.jf_commonSeps.jf_SPACE);
                $stringBuffer.append_1($columnName);
                $stringBuffer.append_1($!jf_EQUAL_QUOTE);
                my $columnValue = $updatedKeyValuePairs.get_1($columnName);
                if ((!($columnValue).defined)) {
                    $columnValue = self.jf_stringUtil.jf_EMPTY_STRING;
                } else {
                    $columnValue = JR.c('org::allbinary::logic::string::regex::replace::Replace').new.jinit_Replace_2(self.jf_sqlStrings.jf_CLOSE_QUOTE, $!jf_ESCAPE_QUOTES).all_1($columnValue);
                }
                $stringBuffer.append_1(self.getValue_1($columnValue));
                $stringBuffer.append_1(self.jf_sqlStrings.jf_CLOSE_QUOTE);
                if (($i < JR.i32($size - 1))) {
                    $stringBuffer.append_1(self.jf_commonSeps.jf_COMMA);
                }
            }
            }
            $stringBuffer.append_1(self.jf_sqlStrings.jf_WHERE);
            $stringBuffer.append_1($key);
            $stringBuffer.append_1(self.jf_sqlStrings.jf_EQUAL_QUOTE);
            $stringBuffer.append_1(self.getValue_1($value));
            $stringBuffer.append_1(self.jf_sqlStrings.jf_CLOSE_QUOTE);
            my $sqlStatement = $stringBuffer.toString_0();
            self.executeSQLStatement_1($sqlStatement);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3((JR.str(self.jf_SUCCESS_SQL_STATEMENT) ~ JR.s($sqlStatement)), self, $!jf_METHOD_UPDATE_WHERE);
            }
            CATCH { default {
                my $jcaughtN72570 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72570, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72570;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                $!jf_logUtil.put_4(JR.arith('PLUS', self.jf_FAILED_SQL_STATEMENT, $stringBuffer), self, $!jf_METHOD_UPDATE_WHERE, $e);
            }
                } else {
                    JR.throw($jcaughtN72570);
                }
            } }
        }
    }
    method updateWhere_2($whereKeyValuePairs is copy, $updatedKeyValuePairs is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_UPDATE);
        $stringBuffer.append_1(self.getTableName_0());
        $stringBuffer.append_1(self.jf_sqlStrings.jf_SET);
        {
            my $keyArray = $updatedKeyValuePairs.keySet_0().toArray_0();
            my $size = $keyArray.elems;
            {
                my $i = 0;
                loop (; ($i < $size); JR.inc('INT', $i, 1)) {
                my $columnName = $keyArray[$i].toString_0();
                $stringBuffer.append_1(self.jf_commonSeps.jf_SPACE);
                $stringBuffer.append_1($columnName);
                $stringBuffer.append_1($!jf_EQUAL_QUOTE);
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                    $!jf_logUtil.putF_3((JR.s($!jf_COLUMN_NAME_LABEL) ~ JR.s($columnName)), self, $!jf_METHOD_UPDATE_WHERE);
                }
                my $columnValue = $updatedKeyValuePairs.get_1($columnName);
                if ((!($columnValue).defined)) {
                    $columnValue = self.jf_stringUtil.jf_EMPTY_STRING;
                } else {
                    $columnValue = JR.c('org::allbinary::logic::string::regex::replace::Replace').new.jinit_Replace_2(self.jf_sqlStrings.jf_CLOSE_QUOTE, $!jf_ESCAPE_QUOTES).all_1($columnValue);
                }
                $stringBuffer.append_1(self.getValue_1($columnValue));
                $stringBuffer.append_1(self.jf_sqlStrings.jf_CLOSE_QUOTE);
                if (($i < JR.i32($size - 1))) {
                    $stringBuffer.append_1(self.jf_commonSeps.jf_COMMA);
                }
            }
            }
            $stringBuffer.append_1(self.jf_sqlStrings.jf_WHERE);
            my $set = $whereKeyValuePairs.keySet_0();
            my $keyArray2 = $set.toArray_0();
            my $size2 = $keyArray2.elems;
            {
                my $i = 0;
                loop (; ($i < $size2); JR.inc('INT', $i, 1)) {
                my $key = $keyArray2[$i];
                my $value = $whereKeyValuePairs.get_1($key);
                {;
                    $stringBuffer.append_1($key);
                    $stringBuffer.append_1(self.jf_sqlStrings.jf_EQUAL_QUOTE);
                    $stringBuffer.append_1(self.getValue_1($value));
                    $stringBuffer.append_1(self.jf_sqlStrings.jf_CLOSE_QUOTE);
                    if (($i < JR.i32($size2 - 1))) {
                        $stringBuffer.append_1(self.jf_sqlStrings.jf_AND);
                    }
                }
            }
            }
            my $sqlStatement = $stringBuffer.toString_0();
            self.executeSQLStatement_1($sqlStatement);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3((JR.str(self.jf_SUCCESS_SQL_STATEMENT) ~ JR.s($sqlStatement)), self, $!jf_METHOD_UPDATE_WHERE);
            }
            CATCH { default {
                my $jcaughtN74154 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74154, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74154;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                $!jf_logUtil.put_4(JR.arith('PLUS', self.jf_FAILED_SQL_STATEMENT, $stringBuffer), self, $!jf_METHOD_UPDATE_WHERE, $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN74154);
                }
            } }
        }
    }
    method deleteWhere_2($key is copy, $value is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_DELETE);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_FROM);
        $stringBuffer.append_1(self.getTableName_0());
        $stringBuffer.append_1(self.jf_sqlStrings.jf_WHERE);
        $stringBuffer.append_1($key);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_EQUAL_QUOTE);
        $stringBuffer.append_1($value);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_CLOSE_QUOTE);
        {
            my $sqlStatement = $stringBuffer.toString_0();
            self.executeSQLStatement_1($sqlStatement);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3((JR.str(self.jf_SUCCESS_SQL_STATEMENT) ~ JR.s($sqlStatement)), self, $!jf_METHOD_DELETE_WHERE);
            }
            CATCH { default {
                my $jcaughtN76509 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76509, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76509;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                $!jf_logUtil.put_4((JR.str(self.jf_FAILED_SQL_STATEMENT) ~ JR.s($stringBuffer.toString_0())), self, $!jf_METHOD_DELETE_WHERE, $e);
            }
                } else {
                    JR.throw($jcaughtN76509);
                }
            } }
        }
    }
    method deleteWhere_1($keysAndValues is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_DELETE);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_FROM);
        $stringBuffer.append_1(self.getTableName_0());
        $stringBuffer.append_1(self.jf_sqlStrings.jf_WHERE);
        {
            my $set = $keysAndValues.keySet_0();
            my $keyArray = $set.toArray_0();
            my $size = $keyArray.elems;
            {
                my $i = 0;
                loop (; ($i < $size); JR.inc('INT', $i, 1)) {
                my $key = $keyArray[$i];
                my $value = JR.newString($keysAndValues.get_1($key));
                $stringBuffer.append_1($key);
                $stringBuffer.append_1(self.jf_sqlStrings.jf_EQUAL_QUOTE);
                $stringBuffer.append_1(self.getValue_1($value));
                $stringBuffer.append_1(self.jf_sqlStrings.jf_CLOSE_QUOTE);
                if (($i < JR.i32($size - 1))) {
                    $stringBuffer.append_1(self.jf_sqlStrings.jf_AND);
                }
            }
            }
            my $sqlStatement = $stringBuffer.toString_0();
            self.executeSQLStatement_1($sqlStatement);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3((JR.str(self.jf_SUCCESS_SQL_STATEMENT) ~ JR.s($sqlStatement)), self, $!jf_METHOD_DELETE_WHERE);
            }
            CATCH { default {
                my $jcaughtN77181 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77181, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77181;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                $!jf_logUtil.put_4((JR.str(self.jf_FAILED_SQL_STATEMENT) ~ JR.s($stringBuffer.toString_0())), self, $!jf_METHOD_DELETE_WHERE, $e);
            }
                } else {
                    JR.throw($jcaughtN77181);
                }
            } }
        }
    }
    method insert_1($values is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_INSERT_INTO);
        $stringBuffer.append_1(self.getTableName_0());
        $stringBuffer.append_1(self.jf_sqlStrings.jf_VALUES);
        {
            {
                my $i = 0;
                loop (; ($i < JR.i32($values.size_0() - 1)); JR.inc('INT', $i, 1)) {
                my $value = self.getValue_1($values.get_1($i));
                $value = JR.c('org::allbinary::logic::string::regex::replace::Replace').new.jinit_Replace_2(self.jf_sqlStrings.jf_ESCAPE, self.jf_sqlStrings.jf_DOUBLE_ESCAPE).all_1($value);
                $stringBuffer.append_1($value);
                $stringBuffer.append_1(self.jf_sqlStrings.jf_SINGLE_QUOTE_COMMA_SEP);
            }
            }
            my $value = self.getValue_1($values.get_1(JR.i32($values.size_0() - 1)));
            $value = JR.c('org::allbinary::logic::string::regex::replace::Replace').new.jinit_Replace_2(self.jf_sqlStrings.jf_ESCAPE, self.jf_sqlStrings.jf_DOUBLE_ESCAPE).all_1($value);
            $stringBuffer.append_1($value);
            $stringBuffer.append_1($!jf_INSERT_END);
            my $sqlStatement = $stringBuffer.toString_0();
            self.executeSQLStatement_1($sqlStatement);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3((JR.str(self.jf_SUCCESS_SQL_STATEMENT) ~ JR.s($sqlStatement)), self, self.jf_INSERT);
            }
            CATCH { default {
                my $jcaughtN78395 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78395, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78395;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                $!jf_logUtil.put_4((JR.str(self.jf_FAILED_SQL_STATEMENT) ~ JR.s($stringBuffer.toString_0())), self, self.jf_INSERT, $e);
            }
                } else {
                    JR.throw($jcaughtN78395);
                }
            } }
        }
    }
    method getRow_1($keysAndValues is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_SELECT_ALL_FROM);
        $stringBuffer.append_1(self.getTableName_0());
        $stringBuffer.append_1(self.jf_sqlStrings.jf_WHERE);
        {
            my $result = Any;
            my $set = $keysAndValues.keySet_0();
            my $keyArray = $set.toArray_0();
            my $size = $keyArray.elems;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $key = $keyArray[$index];
                my $value = JR.newString($keysAndValues.get_1($key));
                $stringBuffer.append_1($key);
                $stringBuffer.append_1(self.jf_sqlStrings.jf_EQUAL_QUOTE);
                $stringBuffer.append_1(self.getValue_1($value));
                $stringBuffer.append_1(self.jf_sqlStrings.jf_CLOSE_QUOTE);
                if (($index < JR.i32($size - 1))) {
                    $stringBuffer.append_1(self.jf_sqlStrings.jf_AND);
                }
            }
            }
            my $sqlStatement = $stringBuffer.toString_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3((JR.s(self.jf_sqlStrings.jf_SQL_STATEMENT_LABEL) ~ JR.s($sqlStatement)), self, $!jf_METHOD_GET_ROW);
            }
            my $rset = self.executeSQLStatement_1($sqlStatement);
            my $resultSetMetaData = $rset.getMetaData_0();
            while ($rset.next_0()) {
                $result = self.jf_stdUtil.createHashMap_0();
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
                    $!jf_logUtil.putF_3((JR.s($!jf_ROW_VALUE_LABEL) ~ JR.s($result.toString_0())), self, $!jf_METHOD_GET_ROW);
                }
                return $result;
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                $!jf_logUtil.putF_3($!jf_NO_RESULTS_IN_RESULT_SET, self, $!jf_METHOD_GET_ROW);
            }
            return Any;
            CATCH { default {
                my $jcaughtN79571 = JR.caught($_);
                if (JR.instanceOf($jcaughtN79571, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN79571;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                $!jf_logUtil.put_4(JR.arith('PLUS', self.jf_FAILED_SQL_STATEMENT, $stringBuffer), self, $!jf_METHOD_GET_ROW, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN79571);
                }
            } }
        }
    }
    method getRows_1($keysAndValues is copy) {
        return self.getRows_2($keysAndValues, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
    }
    method getRows_2($keysAndValues is copy, $more is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_SELECT_ALL_FROM);
        $stringBuffer.append_1(self.getTableName_0());
        $stringBuffer.append_1(self.jf_sqlStrings.jf_WHERE);
        {
            my $rows = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            my $set = $keysAndValues.keySet_0();
            my $keyArray = $set.toArray_0();
            my $size = $keyArray.elems;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $key = $keyArray[$index];
                my $value = JR.newString($keysAndValues.get_1($key));
                $stringBuffer.append_1($key);
                $stringBuffer.append_1(self.jf_sqlStrings.jf_EQUAL_QUOTE);
                $stringBuffer.append_1(self.getValue_1($value));
                $stringBuffer.append_1(self.jf_sqlStrings.jf_CLOSE_QUOTE);
                if (($index < JR.i32($size - 1))) {
                    $stringBuffer.append_1(self.jf_sqlStrings.jf_AND);
                }
            }
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3((JR.s(self.jf_sqlStrings.jf_SQL_STATEMENT_LABEL) ~ JR.str($stringBuffer)), self, $!jf_METHOD_GET_ROWS);
            }
            $stringBuffer.append_1($more);
            my $sqlStatement = $stringBuffer.toString_0();
            my $rset = self.executeSQLStatement_1($sqlStatement);
            my $resultSetMetaData = $rset.getMetaData_0();
            while ($rset.next_0()) {
                my $result = self.jf_stdUtil.createHashMap_0();
                my $columnCount = $resultSetMetaData.getColumnCount_0();
                {
                    my $index = 1;
                    loop (; ($index <= $columnCount); JR.inc('INT', $index, 1)) {
                    my $columnName = $resultSetMetaData.getColumnName_1($index);
                    my $field = $rset.getString_1($columnName);
                    $result.put_2($columnName, $field);
                }
                }
                my $resultAsString = $result.toString_0();
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                    $!jf_logUtil.putF_3((JR.s($!jf_GET_ROW) ~ JR.s($resultAsString)), self, $!jf_METHOD_GET_ROWS);
                }
                $rows.add_1($result);
            }
            return $rows;
            CATCH { default {
                my $jcaughtN81617 = JR.caught($_);
                if (JR.instanceOf($jcaughtN81617, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN81617;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                $!jf_logUtil.put_4(JR.arith('PLUS', self.jf_FAILED_SQL_STATEMENT, $stringBuffer), self, $!jf_METHOD_GET_ROWS, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN81617);
                }
            } }
        }
    }
    method getAllRows_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_SELECT_ALL_FROM);
        $stringBuffer.append_1(self.getTableName_0());
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3((JR.s(self.jf_sqlStrings.jf_SQL_STATEMENT_LABEL) ~ JR.str($stringBuffer)), self, $!jf_METHOD_GET_ALL_ROWS);
            }
            my $rows = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            my $sqlStatement = $stringBuffer.toString_0();
            my $rset = self.executeSQLStatement_1($sqlStatement);
            my $resultSetMetaData = $rset.getMetaData_0();
            while ($rset.next_0()) {
                my $result = self.jf_stdUtil.createHashMap_0();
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
                    $!jf_logUtil.putF_3((JR.s($!jf_ROW_VALUES_LABEL) ~ JR.s($result.toString_0())), self, $!jf_METHOD_GET_ALL_ROWS);
                }
                $rows.add_1($result);
            }
            return $rows;
            CATCH { default {
                my $jcaughtN83580 = JR.caught($_);
                if (JR.instanceOf($jcaughtN83580, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN83580;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                $!jf_logUtil.put_4(JR.arith('PLUS', self.jf_FAILED_SQL_STATEMENT, $stringBuffer), self, $!jf_METHOD_GET_ALL_ROWS, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN83580);
                }
            } }
        }
    }
    method getRowsWhereBetween_4($whereKeyValuePairs is copy, $betweenColumn is copy, $smallest is copy, $largest is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_SELECT_ALL_FROM);
        $stringBuffer.append_1(self.getTableName_0());
        {
            my $rows = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $stringBuffer.append_1(self.jf_sqlStrings.jf_WHERE);
            my $set = $whereKeyValuePairs.keySet_0();
            my $key = Any;
            my $value = Any;
            my $keyArray = $set.toArray_0();
            my $size = $keyArray.elems;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $key = $keyArray[$index];
                $value = $whereKeyValuePairs.get_1($key);
                $stringBuffer.append_1($key);
                $stringBuffer.append_1(self.jf_sqlStrings.jf_EQUAL_QUOTE);
                $stringBuffer.append_1(self.getValue_1($value));
                $stringBuffer.append_1(self.jf_sqlStrings.jf_CLOSE_QUOTE);
                $stringBuffer.append_1(self.jf_sqlStrings.jf_AND);
            }
            }
            $stringBuffer.append_1($betweenColumn);
            $stringBuffer.append_1(self.jf_sqlStrings.jf_MORE_THAN_QUOTE);
            $stringBuffer.append_1($smallest);
            $stringBuffer.append_1(self.jf_sqlStrings.jf_CLOSE_QUOTE);
            $stringBuffer.append_1(self.jf_sqlStrings.jf_AND);
            $stringBuffer.append_1($betweenColumn);
            $stringBuffer.append_1(self.jf_sqlStrings.jf_LESS_THAN_QUOTE);
            $stringBuffer.append_1($largest);
            $stringBuffer.append_1(self.jf_sqlStrings.jf_CLOSE_QUOTE);
            my $sqlStatement = $stringBuffer.toString_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3((JR.s(self.jf_sqlStrings.jf_SQL_STATEMENT_LABEL) ~ JR.s($sqlStatement)), self, $!jf_METHOD_GET_ROWS_WHERE_BETWEEN);
            }
            my $rset = self.executeSQLStatement_1($sqlStatement);
            my $resultSetMetaData = $rset.getMetaData_0();
            my $result = Any;
            my $columnNames = Any;
            my $columnCount = 0;
            my $columnName = Any;
            my $field = Any;
            while ($rset.next_0()) {
                $result = self.jf_stdUtil.createHashMap_0();
                $columnNames = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
                $columnCount = $resultSetMetaData.getColumnCount_0();
                {
                    my $index = 1;
                    loop (; ($index <= $columnCount); JR.inc('INT', $index, 1)) {
                    $columnName = $resultSetMetaData.getColumnName_1($index);
                    $field = $rset.getString_1($columnName);
                    $result.put_2($columnName, $field);
                }
                }
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                    $!jf_logUtil.putF_3((JR.s($!jf_ROW_VALUE_LABEL) ~ JR.s($result.toString_0())), self, $!jf_METHOD_GET_ROWS_WHERE_BETWEEN);
                }
                $rows.add_1($result);
            }
            return $rows;
            CATCH { default {
                my $jcaughtN84786 = JR.caught($_);
                if (JR.instanceOf($jcaughtN84786, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN84786;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                $!jf_logUtil.put_4(JR.arith('PLUS', self.jf_FAILED_SQL_STATEMENT, $stringBuffer), self, $!jf_METHOD_GET_ROWS_WHERE_BETWEEN, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN84786);
                }
            } }
        }
    }
    method getRowsWhereBetween_3($betweenColumn is copy, $smallest is copy, $largest is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_SELECT_ALL_FROM);
        $stringBuffer.append_1(self.getTableName_0());
        {
            my $rows = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $stringBuffer.append_1(self.jf_sqlStrings.jf_WHERE);
            $stringBuffer.append_1($betweenColumn);
            $stringBuffer.append_1(self.jf_sqlStrings.jf_MORE_THAN_QUOTE);
            $stringBuffer.append_1($smallest);
            $stringBuffer.append_1(self.jf_sqlStrings.jf_CLOSE_QUOTE);
            $stringBuffer.append_1(self.jf_sqlStrings.jf_AND);
            $stringBuffer.append_1($betweenColumn);
            $stringBuffer.append_1(self.jf_sqlStrings.jf_LESS_THAN_QUOTE);
            $stringBuffer.append_1($largest);
            $stringBuffer.append_1(self.jf_sqlStrings.jf_CLOSE_QUOTE);
            my $sqlStatement = $stringBuffer.toString_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3((JR.s(self.jf_sqlStrings.jf_SQL_STATEMENT_LABEL) ~ JR.s($sqlStatement)), self, $!jf_METHOD_GET_ROWS_WHERE_BETWEEN);
            }
            my $rset = self.executeSQLStatement_1($sqlStatement);
            my $resultSetMetaData = $rset.getMetaData_0();
            my $columnName = Any;
            my $field = Any;
            my $result = Any;
            my $columnNames = Any;
            my $columnCount = 0;
            while ($rset.next_0()) {
                $result = self.jf_stdUtil.createHashMap_0();
                $columnNames = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
                $columnCount = $resultSetMetaData.getColumnCount_0();
                {
                    my $index = 1;
                    loop (; ($index <= $columnCount); JR.inc('INT', $index, 1)) {
                    $columnName = $resultSetMetaData.getColumnName_1($index);
                    $field = $rset.getString_1($columnName);
                    $result.put_2($columnName, $field);
                }
                }
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                    $!jf_logUtil.putF_3((JR.s($!jf_ROW_VALUE_LABEL) ~ JR.s($result.toString_0())), self, $!jf_METHOD_GET_ROWS_WHERE_BETWEEN);
                }
                $rows.add_1($result);
            }
            return $rows;
            CATCH { default {
                my $jcaughtN87153 = JR.caught($_);
                if (JR.instanceOf($jcaughtN87153, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN87153;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                $!jf_logUtil.put_4(JR.arith('PLUS', self.jf_FAILED_SQL_STATEMENT, $stringBuffer), self, $!jf_METHOD_GET_ROWS_WHERE_BETWEEN, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN87153);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::communication::sql::AbSqlRow', org::allbinary::logic::communication::sql::AbSqlRow);

