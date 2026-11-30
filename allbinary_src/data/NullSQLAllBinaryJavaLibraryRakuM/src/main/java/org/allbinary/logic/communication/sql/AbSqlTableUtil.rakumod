# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql
use v6.d;
need JR;
need java::lang::Object;
my $jci_AbSqlTableUtil;
my $jsf_AbSqlTableUtil__instance = Any;

class org::allbinary::logic::communication::sql::AbSqlTableUtil is java::lang::Object {
    has $.jf_TABLE_LABEL is rw = Any;
    has $.jf_stringUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_commonSeps is rw = Any;
    has $.jf_sqlStrings is rw = Any;

    submethod TWEAK() { $jci_AbSqlTableUtil or org::allbinary::logic::communication::sql::AbSqlTableUtil.jclinit; }

    method jclinit() {
        return if $jci_AbSqlTableUtil;
        $jci_AbSqlTableUtil = True;
        $jsf_AbSqlTableUtil__instance = JR.c('org::allbinary::logic::communication::sql::AbSqlTableUtil').new.jinit_AbSqlTableUtil_0();
    }
    method jsget_instance() is rw { $jci_AbSqlTableUtil or org::allbinary::logic::communication::sql::AbSqlTableUtil.jclinit; $jsf_AbSqlTableUtil__instance }

    method initFields_AbSqlTableUtil() {
        $!jf_TABLE_LABEL = 'Table: ';
        $!jf_stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        $!jf_sqlStrings = JR.c('org::allbinary::logic::communication::sql::SqlStrings').getInstance_0();
        self;
    }

    method jinit_AbSqlTableUtil_0() {
        self.jinit_Object_0();
        self.initFields_AbSqlTableUtil();
        self;
    }
    method getInstance_0() {
        $jci_AbSqlTableUtil or org::allbinary::logic::communication::sql::AbSqlTableUtil.jclinit;
        return $jsf_AbSqlTableUtil__instance;
    }
    method backupTable_1($abSqlTable is copy) {
        my $tableName = $abSqlTable.getTableName_0();
        return (JR.s((JR.s($!jf_TABLE_LABEL) ~ JR.s($tableName))) ~ JR.s(' Backup Failed'));
    }
    method restoreTable_2($abSqlTable is copy, $portion is copy) {
        my $tableName = $abSqlTable.getTableName_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($!jf_TABLE_LABEL);
        $stringBuffer.append_1($tableName);
        $stringBuffer.append_1(' Restoration Failed');
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::logic::communication::sql::AbSqlTableUtil', org::allbinary::logic::communication::sql::AbSqlTableUtil);

