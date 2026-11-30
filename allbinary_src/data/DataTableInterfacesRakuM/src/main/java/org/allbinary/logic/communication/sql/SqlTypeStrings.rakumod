# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql
use v6.d;
need JR;
need java::lang::Object;
my $jci_SqlTypeStrings;
my $jsf_SqlTypeStrings__instance = Any;

class org::allbinary::logic::communication::sql::SqlTypeStrings is java::lang::Object {
    has $.jf_CHAR_COLUMN is rw = Any;
    has $.jf_INT_COLUMN is rw = Any;
    has $.jf_MAX_SIZE is rw = Any;
    has $.jf_SIXTY_SIZE is rw = Any;
    has $.jf_NOT_NULL is rw = Any;
    has $.jf_ONE_SIZE is rw = Any;
    has $.jf_TWO_SIZE is rw = Any;
    has $.jf_THREE_SIZE is rw = Any;
    has $.jf_SIX_SIZE is rw = Any;
    has $.jf_ELEVEN_SIZE is rw = Any;
    has $.jf_TWELVE_SIZE is rw = Any;
    has $.jf_ONE_KB_CHAR_COLUMN is rw = Any;
    has $.jf_MAX_CHAR_COLUMN is rw = Any;
    has $.jf_MAX_CHAR_COLUMN_NOT_NULL is rw = Any;
    has $.jf_SIXTY_CHAR_COLUMN_NOT_NULL is rw = Any;
    has $.jf_ONE_CHAR_COLUMN_NOT_NULL is rw = Any;
    has $.jf_SIX_CHAR_COLUMN_NOT_NULL is rw = Any;
    has $.jf_TWELVE_CHAR_COLUMN_NOT_NULL is rw = Any;
    has $.jf_TWO_INT_NOT_NULL is rw = Any;
    has $.jf_THREE_INT_NOT_NULL is rw = Any;
    has $.jf_FOUR_INT_NOT_NULL is rw = Any;
    has $.jf_MAX_INT_NOT_NULL is rw = Any;
    has $.jf_MAX_INT_UNSIGNED is rw = Any;
    has $.jf_MAX_INT_UNSIGNED_NOT_NULL is rw = Any;
    has $.jf_MAX_BIG_INT_NOT_NULL is rw = Any;
    has $.jf_MAX_BIG_INT_UNSIGNED is rw = Any;
    has $.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL is rw = Any;
    has $.jf_MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL is rw = Any;
    has $.jf_LONG_BLOB is rw = Any;
    has $.jf_BLOB is rw = Any;
    has $.jf_BLOB_NOT_NULL is rw = Any;

    submethod TWEAK() { $jci_SqlTypeStrings or org::allbinary::logic::communication::sql::SqlTypeStrings.jclinit; }

    method jclinit() {
        return if $jci_SqlTypeStrings;
        $jci_SqlTypeStrings = True;
        $jsf_SqlTypeStrings__instance = JR.c('org::allbinary::logic::communication::sql::SqlTypeStrings').new.jinit_SqlTypeStrings_0();
    }
    method jsget_instance() is rw { $jci_SqlTypeStrings or org::allbinary::logic::communication::sql::SqlTypeStrings.jclinit; $jsf_SqlTypeStrings__instance }

    method initFields_SqlTypeStrings() {
        $!jf_CHAR_COLUMN = 'VARCHAR';
        $!jf_INT_COLUMN = 'VARCHAR';
        $!jf_MAX_SIZE = '(255)';
        $!jf_SIXTY_SIZE = '(60)';
        $!jf_NOT_NULL = 'NOT NULL';
        $!jf_ONE_SIZE = '(1)';
        $!jf_TWO_SIZE = '(2)';
        $!jf_THREE_SIZE = '(3)';
        $!jf_SIX_SIZE = '(6)';
        $!jf_ELEVEN_SIZE = '(11)';
        $!jf_TWELVE_SIZE = '(12)';
        $!jf_ONE_KB_CHAR_COLUMN = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE).append_1($!jf_CHAR_COLUMN).append_1('(1024)').append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COMMA_SEP).toString_0();
        $!jf_MAX_CHAR_COLUMN = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE).append_1($!jf_CHAR_COLUMN).append_1($!jf_MAX_SIZE).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COMMA_SEP).toString_0();
        $!jf_MAX_CHAR_COLUMN_NOT_NULL = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE).append_1($!jf_CHAR_COLUMN).append_1($!jf_MAX_SIZE).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE).append_1($!jf_NOT_NULL).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COMMA_SEP).toString_0();
        $!jf_SIXTY_CHAR_COLUMN_NOT_NULL = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE).append_1($!jf_CHAR_COLUMN).append_1($!jf_SIXTY_SIZE).append_1($!jf_NOT_NULL).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COMMA_SEP).toString_0();
        $!jf_ONE_CHAR_COLUMN_NOT_NULL = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE).append_1($!jf_CHAR_COLUMN).append_1($!jf_ONE_SIZE).append_1($!jf_NOT_NULL).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COMMA_SEP).toString_0();
        $!jf_SIX_CHAR_COLUMN_NOT_NULL = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE).append_1($!jf_CHAR_COLUMN).append_1($!jf_SIX_SIZE).append_1($!jf_NOT_NULL).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COMMA_SEP).toString_0();
        $!jf_TWELVE_CHAR_COLUMN_NOT_NULL = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE).append_1($!jf_CHAR_COLUMN).append_1($!jf_TWELVE_SIZE).append_1($!jf_NOT_NULL).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COMMA_SEP).toString_0();
        $!jf_TWO_INT_NOT_NULL = ' INT(2) NOT NULL, ';
        $!jf_THREE_INT_NOT_NULL = ' INT(3) NOT NULL, ';
        $!jf_FOUR_INT_NOT_NULL = ' INT(4) NOT NULL, ';
        $!jf_MAX_INT_NOT_NULL = ' INT(11) NOT NULL, ';
        $!jf_MAX_INT_UNSIGNED = ' INT(11) UNSIGNED, ';
        $!jf_MAX_INT_UNSIGNED_NOT_NULL = ' INT(11) UNSIGNED NOT NULL, ';
        $!jf_MAX_BIG_INT_NOT_NULL = ' BIGINT(19) NOT NULL, ';
        $!jf_MAX_BIG_INT_UNSIGNED = ' BIGINT(19) UNSIGNED, ';
        $!jf_MAX_BIG_INT_UNSIGNED_NOT_NULL = ' BIGINT(19) UNSIGNED NOT NULL, ';
        $!jf_MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL = ' BIGINT(19) UNSIGNED AUTO_INCREMENT NOT NULL,';
        $!jf_LONG_BLOB = ' LONGBLOB, ';
        $!jf_BLOB = ' BLOB, ';
        $!jf_BLOB_NOT_NULL = ' BLOB NOT NULL, ';
        self;
    }

    method jinit_SqlTypeStrings_0() {
        self.jinit_Object_0();
        self.initFields_SqlTypeStrings();
        self;
    }
    method getInstance_0() {
        $jci_SqlTypeStrings or org::allbinary::logic::communication::sql::SqlTypeStrings.jclinit;
        return $jsf_SqlTypeStrings__instance;
    }
}


JR.register('org::allbinary::logic::communication::sql::SqlTypeStrings', org::allbinary::logic::communication::sql::SqlTypeStrings);

