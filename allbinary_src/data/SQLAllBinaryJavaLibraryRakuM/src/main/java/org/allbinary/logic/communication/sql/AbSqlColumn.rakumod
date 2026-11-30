# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::sql::AbSqlTable;
my $jci_AbSqlColumn;

class org::allbinary::logic::communication::sql::AbSqlColumn is org::allbinary::logic::communication::sql::AbSqlTable {
    has $.jf_logUtil is rw = Any;
    has $.jf_LARGEST_INT_VALUE_IN_COLUMN is rw = Any;
    has $.jf_METHOD_GET_LARGETS_INTEGER_IN_COLUMN is rw = Any;
    has $.jf_METHOD_GET_COLUMN is rw = Any;
    has $.jf_METHOD_GET_COLUMN_WHERE is rw = Any;
    has $.jf_INVALID_RESULT is rw = Any;

    submethod TWEAK() { $jci_AbSqlColumn or org::allbinary::logic::communication::sql::AbSqlColumn.jclinit; }

    method jclinit() {
        return if $jci_AbSqlColumn;
        $jci_AbSqlColumn = True;
        org::allbinary::logic::communication::sql::AbSqlTable.jclinit;
    }

    method initFields_AbSqlColumn() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_LARGEST_INT_VALUE_IN_COLUMN = "\nLargest Int Value in column: ";
        $!jf_METHOD_GET_LARGETS_INTEGER_IN_COLUMN = 'getLargestIntegerInColumn';
        $!jf_METHOD_GET_COLUMN = 'getColumn';
        $!jf_METHOD_GET_COLUMN_WHERE = 'getColumnWhere';
        $!jf_INVALID_RESULT = '-1';
        self;
    }
    method jinit_AbSqlColumn_1($databaseConnectionInfoInterface is copy) {
        self.jinit_AbSqlTable_1($databaseConnectionInfoInterface);
        self.initFields_AbSqlColumn();
        self;
    }
    method getLargestIntegerInColumnWhere_3($columnName is copy, $key is copy, $value is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_SELECT);
        $stringBuffer.append_1($columnName);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_FROM);
        $stringBuffer.append_1(self.getTableName_0());
        $stringBuffer.append_1(self.jf_sqlStrings.jf_WHERE);
        $stringBuffer.append_1($key);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_EQUAL_QUOTE);
        $stringBuffer.append_1($value);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_CLOSE_QUOTE);
        my $sqlStatement = $stringBuffer.toString_0();
        {
            my $largest = 0;
            my $rset = self.executeSQLStatement_1($sqlStatement);
            while ($rset.next_0()) {
                my $intValue = $rset.getInt_1($columnName);
                if (($intValue > $largest)) {
                    $largest = $intValue;
                }
            }
            my $largestAsString = $largest.toString_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $stringBuffer.delete_2(0, $stringBuffer.length_0());
                $stringBuffer.append_1(self.jf_sqlStrings.jf_SQL_STATEMENT_LABEL);
                $stringBuffer.append_1($sqlStatement);
                $stringBuffer.append_1($!jf_LARGEST_INT_VALUE_IN_COLUMN);
                $stringBuffer.append_1($largestAsString);
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $!jf_METHOD_GET_LARGETS_INTEGER_IN_COLUMN);
            }
            return $largestAsString;
            CATCH { default {
                my $jcaughtN71781 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71781, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71781;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                $!jf_logUtil.put_4((JR.str(self.jf_FAILED_SQL_STATEMENT) ~ JR.s($sqlStatement)), self, $!jf_METHOD_GET_LARGETS_INTEGER_IN_COLUMN, $e);
            }
            return $!jf_INVALID_RESULT;
                } else {
                    JR.throw($jcaughtN71781);
                }
            } }
        }
    }
    method getColumn_1($columnName is copy) {
        my $column = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_SELECT);
        $stringBuffer.append_1($columnName);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_FROM);
        $stringBuffer.append_1(self.getTableName_0());
        my $sqlStatement = $stringBuffer.toString_0();
        {
            my $rset = self.executeSQLStatement_1($sqlStatement);
            while ($rset.next_0()) {
                my $field = $rset.getObject_1($columnName).toString_0();
                $column.add_1($field);
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $stringBuffer.delete_2(0, $stringBuffer.length_0());
                $stringBuffer.append_1(self.jf_sqlStrings.jf_SQL_STATEMENT_LABEL);
                $stringBuffer.append_1($sqlStatement);
                $stringBuffer.append_1(self.jf_sqlStrings.jf_COLUMN_VALUE);
                $stringBuffer.append_1($column.toString_0());
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $!jf_METHOD_GET_COLUMN);
            }
            return $column;
            CATCH { default {
                my $jcaughtN72948 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72948, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72948;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                $!jf_logUtil.put_4((JR.str(self.jf_FAILED_SQL_STATEMENT) ~ JR.s($sqlStatement)), self, $!jf_METHOD_GET_COLUMN, $e);
            }
            return $column;
                } else {
                    JR.throw($jcaughtN72948);
                }
            } }
        }
    }
    method getColumnWhere_3($columnName is copy, $key is copy, $value is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_SELECT);
        $stringBuffer.append_1($columnName);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_FROM);
        $stringBuffer.append_1(self.getTableName_0());
        $stringBuffer.append_1(self.jf_sqlStrings.jf_WHERE);
        $stringBuffer.append_1($key);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_EQUAL_QUOTE);
        $stringBuffer.append_1($value);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_CLOSE_QUOTE);
        my $sqlStatement = $stringBuffer.toString_0();
        my $column = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $rset = Any;
        my $field = Any;
        {
            $rset = self.executeSQLStatement_1($sqlStatement);
            while ($rset.next_0()) {
                $field = $rset.getObject_1($columnName).toString_0();
                $column.add_1($field);
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $stringBuffer.delete_2(0, $stringBuffer.length_0());
                $stringBuffer.append_1(self.jf_sqlStrings.jf_SQL_STATEMENT_LABEL);
                $stringBuffer.append_1($sqlStatement);
                $stringBuffer.append_1(self.jf_sqlStrings.jf_COLUMN_VALUE);
                $stringBuffer.append_1($column.toString_0());
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $!jf_METHOD_GET_COLUMN_WHERE);
            }
            return $column;
            CATCH { default {
                my $jcaughtN74216 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74216, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74216;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                $!jf_logUtil.put_4((JR.str(self.jf_FAILED_SQL_STATEMENT) ~ JR.s($sqlStatement)), self, $!jf_METHOD_GET_COLUMN_WHERE, $e);
            }
            return $column;
                } else {
                    JR.throw($jcaughtN74216);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::communication::sql::AbSqlColumn', org::allbinary::logic::communication::sql::AbSqlColumn);

