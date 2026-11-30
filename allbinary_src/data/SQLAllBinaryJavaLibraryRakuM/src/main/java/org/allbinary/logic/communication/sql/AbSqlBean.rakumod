# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::sql::AbSqlRow;
my $jci_AbSqlBean;

class org::allbinary::logic::communication::sql::AbSqlBean is org::allbinary::logic::communication::sql::AbSqlRow {
    has $.jf_logUtil is rw = Any;
    has $.jf_METHOD_GET_FIELD is rw = Any;
    has $.jf_METHOD_IS_SUBSET_OF_ENTRY is rw = Any;

    submethod TWEAK() { $jci_AbSqlBean or org::allbinary::logic::communication::sql::AbSqlBean.jclinit; }

    method jclinit() {
        return if $jci_AbSqlBean;
        $jci_AbSqlBean = True;
        org::allbinary::logic::communication::sql::AbSqlRow.jclinit;
    }

    method initFields_AbSqlBean() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_METHOD_GET_FIELD = 'getField';
        $!jf_METHOD_IS_SUBSET_OF_ENTRY = 'isSubsetOfEntry';
        self;
    }
    method jinit_AbSqlBean_1($databaseConnectionInfoInterface is copy) {
        self.jinit_AbSqlRow_1($databaseConnectionInfoInterface);
        self.initFields_AbSqlBean();
        self;
    }
    method getField_3($key is copy, $value is copy, $requestedField is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_SELECT);
        $stringBuffer.append_1($requestedField);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_FROM);
        $stringBuffer.append_1(self.getTableName_0());
        $stringBuffer.append_1(self.jf_sqlStrings.jf_WHERE);
        $stringBuffer.append_1($key);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_EQUAL_QUOTE);
        $stringBuffer.append_1($value);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_CLOSE_QUOTE);
        my $sqlStatement = $stringBuffer.toString_0();
        {
            my $field = self.jf_stringUtil.jf_EMPTY_STRING;
            my $rset = self.executeSQLStatement_1($sqlStatement);
            while ($rset.next_0()) {
                $field = $rset.getString_1($requestedField);
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                    $stringBuffer.delete_2(0, $stringBuffer.length_0());
                    $stringBuffer.append_1(self.jf_sqlStrings.jf_SQL_STATEMENT_LABEL);
                    $stringBuffer.append_1($sqlStatement);
                    $stringBuffer.append_1(self.jf_sqlStrings.jf_FIELD_VALUE);
                    $stringBuffer.append_1($field);
                    $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $!jf_METHOD_GET_FIELD);
                }
                return $field;
            }
            return Any;
            CATCH { default {
                my $jcaughtN72023 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72023, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72023;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                $!jf_logUtil.put_4((JR.str(self.jf_FAILED_SQL_STATEMENT) ~ JR.s($sqlStatement)), self, $!jf_METHOD_GET_FIELD, $e);
            }
            return (JR.str(self.jf_FAILED_SQL_STATEMENT) ~ JR.s($sqlStatement));
                } else {
                    JR.throw($jcaughtN72023);
                }
            } }
        }
    }
    method getField_2($keysAndValues is copy, $requestedField is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_SELECT);
        $stringBuffer.append_1($requestedField);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_FROM);
        $stringBuffer.append_1(self.getTableName_0());
        $stringBuffer.append_1(self.jf_sqlStrings.jf_WHERE);
        {
            my $field = self.jf_stringUtil.jf_EMPTY_STRING;
            my $set = $keysAndValues.keySet_0();
            my $keyArray = $set.toArray_0();
            my $size = $keyArray.elems;
            my $key = Any;
            my $value = Any;
            {
                my $i = 0;
                loop (; ($i < $size); JR.inc('INT', $i, 1)) {
                $key = $keyArray[$i];
                $value = JR.newString($keysAndValues.get_1($key));
                $stringBuffer.append_1($key);
                $stringBuffer.append_1(self.jf_sqlStrings.jf_EQUAL_QUOTE);
                $stringBuffer.append_1($value);
                $stringBuffer.append_1(self.jf_sqlStrings.jf_CLOSE_QUOTE);
                if (($i < JR.i32($size - 1))) {
                    $stringBuffer.append_1(self.jf_sqlStrings.jf_AND);
                }
            }
            }
            my $sqlStatement = $stringBuffer.toString_0();
            my $rset = self.executeSQLStatement_1($sqlStatement);
            while ($rset.next_0()) {
                $field = $rset.getString_1($requestedField);
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                    $stringBuffer.delete_2(0, $stringBuffer.length_0());
                    $stringBuffer.append_1(self.jf_sqlStrings.jf_SQL_STATEMENT_LABEL);
                    $stringBuffer.append_1($sqlStatement);
                    $stringBuffer.append_1(self.jf_sqlStrings.jf_FIELD_VALUE);
                    $stringBuffer.append_1($field);
                    $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $!jf_METHOD_GET_FIELD);
                }
                return $field;
            }
            return Any;
            CATCH { default {
                my $jcaughtN73062 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73062, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73062;
            my $sqlStatement = $stringBuffer.toString_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                $!jf_logUtil.put_4((JR.str(self.jf_FAILED_SQL_STATEMENT) ~ JR.s($sqlStatement)), self, $!jf_METHOD_GET_FIELD, $e);
            }
            return (JR.str(self.jf_FAILED_SQL_STATEMENT) ~ JR.s($sqlStatement));
                } else {
                    JR.throw($jcaughtN73062);
                }
            } }
        }
    }
    method isSubsetOfEntry_3($key is copy, $value is copy, $columnsAndValues is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_SELECT);
        {
            my $keyArray = $columnsAndValues.keySet_0().toArray_0();
            my $size = $keyArray.elems;
            $stringBuffer.append_1(self.jf_commonSeps.jf_SPACE);
            $stringBuffer.append_1($key);
            {
                my $i = 0;
                loop (; ($i < $size); JR.inc('INT', $i, 1)) {
                $stringBuffer.append_1(self.jf_commonSeps.jf_SPACE);
                $stringBuffer.append_1($keyArray[$i].toString_0());
            }
            }
            $stringBuffer.append_1(self.jf_sqlStrings.jf_FROM);
            $stringBuffer.append_1(self.getTableName_0());
            $stringBuffer.append_1(self.jf_sqlStrings.jf_WHERE);
            $stringBuffer.append_1($key);
            $stringBuffer.append_1(self.jf_sqlStrings.jf_EQUAL_QUOTE);
            $stringBuffer.append_1($value);
            $stringBuffer.append_1(self.jf_sqlStrings.jf_CLOSE_QUOTE);
            my $sqlStatement = $stringBuffer.toString_0();
            my $rset = self.executeSQLStatement_1($sqlStatement);
            my $columnName = Any;
            my $field = Any;
            while ($rset.next_0()) {
                my $keyArray2 = $columnsAndValues.keySet_0().toArray_0();
                my $size2 = $keyArray2.elems;
                {
                    my $i = 0;
                    loop (; ($i < $size2); JR.inc('INT', $i, 1)) {
                    $columnName = $keyArray2[$i].toString_0();
                    $field = $rset.getObject_1($columnName).toString_0();
                    if (($field.compareTo_1($columnsAndValues.get_1($columnName)) != 0)) {
                        return JR.c('org::allbinary::globals::GLOBALS2').jsget_NOTASUBSET;
                    }
                }
                }
            }
            if ((!JR.same($rset.getRow_0(), 1))) {
                return JR.c('org::allbinary::globals::GLOBALS2').jsget_NOTASUBSET;
            } else {
                return JR.c('org::allbinary::globals::GLOBALS2').jsget_ISASUBSET;
            }
            CATCH { default {
                my $jcaughtN74656 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74656, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74656;
            my $sqlStatement = $stringBuffer.toString_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                $!jf_logUtil.put_4((JR.str(self.jf_FAILED_SQL_STATEMENT) ~ JR.s($sqlStatement)), self, $!jf_METHOD_IS_SUBSET_OF_ENTRY, $e);
            }
            return (JR.str(self.jf_FAILED_SQL_STATEMENT) ~ JR.s($sqlStatement));
                } else {
                    JR.throw($jcaughtN74656);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::communication::sql::AbSqlBean', org::allbinary::logic::communication::sql::AbSqlBean);

