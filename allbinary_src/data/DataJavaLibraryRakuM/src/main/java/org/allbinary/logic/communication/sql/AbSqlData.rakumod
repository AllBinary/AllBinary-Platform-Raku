# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql
use v6.d;
need JR;
need java::lang::Object;
my $jci_AbSqlData;
my $jsf_AbSqlData__ANYSINGLECHARACTERMATCH = '_';
my $jsf_AbSqlData__ANYMULTICHARACTERMATCH = '%';
my $jsf_AbSqlData__MAXNUM = 19;
my $jsf_AbSqlData__MINSTRING = 1;
my $jsf_AbSqlData__MAXSTRING = 255;
my $jsf_AbSqlData__MAXBLOB = 32000;

class org::allbinary::logic::communication::sql::AbSqlData is java::lang::Object {

    submethod TWEAK() { $jci_AbSqlData or org::allbinary::logic::communication::sql::AbSqlData.jclinit; }

    method jclinit() {
        return if $jci_AbSqlData;
        $jci_AbSqlData = True;
    }
    method jsget_ANYSINGLECHARACTERMATCH() is rw { $jci_AbSqlData or org::allbinary::logic::communication::sql::AbSqlData.jclinit; $jsf_AbSqlData__ANYSINGLECHARACTERMATCH }
    method jsget_ANYMULTICHARACTERMATCH() is rw { $jci_AbSqlData or org::allbinary::logic::communication::sql::AbSqlData.jclinit; $jsf_AbSqlData__ANYMULTICHARACTERMATCH }
    method jsget_MAXNUM() is rw { $jci_AbSqlData or org::allbinary::logic::communication::sql::AbSqlData.jclinit; $jsf_AbSqlData__MAXNUM }
    method jsget_MINSTRING() is rw { $jci_AbSqlData or org::allbinary::logic::communication::sql::AbSqlData.jclinit; $jsf_AbSqlData__MINSTRING }
    method jsget_MAXSTRING() is rw { $jci_AbSqlData or org::allbinary::logic::communication::sql::AbSqlData.jclinit; $jsf_AbSqlData__MAXSTRING }
    method jsget_MAXBLOB() is rw { $jci_AbSqlData or org::allbinary::logic::communication::sql::AbSqlData.jclinit; $jsf_AbSqlData__MAXBLOB }

    method initFields_AbSqlData() {
        self;
    }
    method jinit_AbSqlData_0() {
        self.jinit_Object_0();
        self.initFields_AbSqlData();
        self;
    }
}


JR.register('org::allbinary::logic::communication::sql::AbSqlData', org::allbinary::logic::communication::sql::AbSqlData);

