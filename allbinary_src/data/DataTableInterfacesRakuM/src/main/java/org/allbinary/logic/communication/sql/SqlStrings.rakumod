# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql
use v6.d;
need JR;
need java::lang::Object;
my $jci_SqlStrings;
my $jsf_SqlStrings__instance = Any;

class org::allbinary::logic::communication::sql::SqlStrings is java::lang::Object {
    has $.jf_CREATE_DATABASE is rw = Any;
    has $.jf_DROP_TABLE is rw = Any;
    has $.jf_CREATE_TABLE is rw = Any;
    has $.jf_START is rw = Any;
    has $.jf_SELECT is rw = Any;
    has $.jf_FROM is rw = Any;
    has $.jf_SELECT_ALL is rw = Any;
    has $.jf_WHERE is rw = Any;
    has $.jf_AND is rw = Any;
    has $.jf_UPDATE is rw = Any;
    has $.jf_SET is rw = Any;
    has $.jf_SELECT_ALL_FROM is rw = Any;
    has $.jf_DELETE is rw = Any;
    has $.jf_LIKE_QUOTE is rw = Any;
    has $.jf_INSERT_INTO is rw = Any;
    has $.jf_VALUES is rw = Any;
    has $.jf_ORDER_BY is rw = Any;
    has $.jf_COUNT is rw = Any;
    has $.jf_ASC is rw = Any;
    has $.jf_DESC is rw = Any;
    has $.jf_PRIMARY_KEY is rw = Any;
    has $.jf_END is rw = Any;
    has $.jf_EQUAL_QUOTE is rw = Any;
    has $.jf_CLOSE_QUOTE is rw = Any;
    has $.jf_EQUAL_QUOTE_NO_SPACE is rw = Any;
    has $.jf_ESCAPE is rw = Any;
    has $.jf_DOUBLE_ESCAPE is rw = Any;
    has $.jf_MORE_THAN_QUOTE is rw = Any;
    has $.jf_LESS_THAN_QUOTE is rw = Any;
    has $.jf_SINGLE_QUOTE_COMMA_SEP is rw = Any;
    has $.jf_ID is rw = Any;
    has $.jf_SQL_STATEMENT_LABEL is rw = Any;
    has $.jf_COLUMN_VALUE is rw = Any;
    has $.jf_CREATE_RETURN is rw = Any;
    has $.jf_FIELD_VALUE is rw = Any;

    submethod TWEAK() { $jci_SqlStrings or org::allbinary::logic::communication::sql::SqlStrings.jclinit; }

    method jclinit() {
        return if $jci_SqlStrings;
        $jci_SqlStrings = True;
        $jsf_SqlStrings__instance = JR.c('org::allbinary::logic::communication::sql::SqlStrings').new.jinit_SqlStrings_0();
    }
    method jsget_instance() is rw { $jci_SqlStrings or org::allbinary::logic::communication::sql::SqlStrings.jclinit; $jsf_SqlStrings__instance }

    method initFields_SqlStrings() {
        $!jf_CREATE_DATABASE = 'CREATE DATABASE ';
        $!jf_DROP_TABLE = 'DROP TABLE ';
        $!jf_CREATE_TABLE = 'CREATE TABLE ';
        $!jf_START = ' (';
        $!jf_SELECT = 'SELECT ';
        $!jf_FROM = ' FROM ';
        $!jf_SELECT_ALL = 'SELECT *';
        $!jf_WHERE = ' WHERE ';
        $!jf_AND = ' AND ';
        $!jf_UPDATE = 'UPDATE ';
        $!jf_SET = ' SET ';
        $!jf_SELECT_ALL_FROM = (JR.s($!jf_SELECT_ALL) ~ JR.s($!jf_FROM));
        $!jf_DELETE = 'DELETE';
        $!jf_LIKE_QUOTE = " LIKE \"";
        $!jf_INSERT_INTO = 'INSERT INTO ';
        $!jf_VALUES = ' VALUES (\'';
        $!jf_ORDER_BY = 'ORDER BY';
        $!jf_COUNT = 'COUNT(';
        $!jf_ASC = 'ASC';
        $!jf_DESC = 'DESC';
        $!jf_PRIMARY_KEY = 'PRIMARY KEY(';
        $!jf_END = ') )';
        $!jf_EQUAL_QUOTE = " = \"";
        $!jf_CLOSE_QUOTE = JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_QUOTE;
        $!jf_EQUAL_QUOTE_NO_SPACE = "=\"";
        $!jf_ESCAPE = "\\";
        $!jf_DOUBLE_ESCAPE = "\\\\";
        $!jf_MORE_THAN_QUOTE = " > \"";
        $!jf_LESS_THAN_QUOTE = " < \"";
        $!jf_SINGLE_QUOTE_COMMA_SEP = '\',\'';
        $!jf_ID = 'ID';
        $!jf_SQL_STATEMENT_LABEL = 'SQL Statement: ';
        $!jf_COLUMN_VALUE = "\nColumn Value: ";
        $!jf_CREATE_RETURN = ' Created Successfully';
        $!jf_FIELD_VALUE = "\nField Value: ";
        self;
    }

    method jinit_SqlStrings_0() {
        self.jinit_Object_0();
        self.initFields_SqlStrings();
        self;
    }
    method getInstance_0() {
        $jci_SqlStrings or org::allbinary::logic::communication::sql::SqlStrings.jclinit;
        return $jsf_SqlStrings__instance;
    }
}


JR.register('org::allbinary::logic::communication::sql::SqlStrings', org::allbinary::logic::communication::sql::SqlStrings);

