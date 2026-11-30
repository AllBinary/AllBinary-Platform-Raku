# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp
use v6.d;
need JR;
need java::lang::Object;
my $jci_EmailData;
my $jsf_EmailData__SERVER = 'EMAIL_SERVER';
my $jsf_EmailData__NAME = 'EMAIL_NAME';
my $jsf_EmailData__FROM = 'EMAIL_FROM';
my $jsf_EmailData__TO = 'EMAIL_TO';
my $jsf_EmailData__CC = 'EMAIL_CC';
my $jsf_EmailData__BCC = 'EMAIL_BCC';
my $jsf_EmailData__SUBJECT = 'EMAIL_SUBJECT';
my $jsf_EmailData__CONTENT = 'EMAIL_CONTENT';

class org::allbinary::logic::communication::smtp::EmailData is java::lang::Object {

    submethod TWEAK() { $jci_EmailData or org::allbinary::logic::communication::smtp::EmailData.jclinit; }

    method jclinit() {
        return if $jci_EmailData;
        $jci_EmailData = True;
    }
    method jsget_SERVER() is rw { $jci_EmailData or org::allbinary::logic::communication::smtp::EmailData.jclinit; $jsf_EmailData__SERVER }
    method jsget_NAME() is rw { $jci_EmailData or org::allbinary::logic::communication::smtp::EmailData.jclinit; $jsf_EmailData__NAME }
    method jsget_FROM() is rw { $jci_EmailData or org::allbinary::logic::communication::smtp::EmailData.jclinit; $jsf_EmailData__FROM }
    method jsget_TO() is rw { $jci_EmailData or org::allbinary::logic::communication::smtp::EmailData.jclinit; $jsf_EmailData__TO }
    method jsget_CC() is rw { $jci_EmailData or org::allbinary::logic::communication::smtp::EmailData.jclinit; $jsf_EmailData__CC }
    method jsget_BCC() is rw { $jci_EmailData or org::allbinary::logic::communication::smtp::EmailData.jclinit; $jsf_EmailData__BCC }
    method jsget_SUBJECT() is rw { $jci_EmailData or org::allbinary::logic::communication::smtp::EmailData.jclinit; $jsf_EmailData__SUBJECT }
    method jsget_CONTENT() is rw { $jci_EmailData or org::allbinary::logic::communication::smtp::EmailData.jclinit; $jsf_EmailData__CONTENT }

    method initFields_EmailData() {
        self;
    }
    method jinit_EmailData_0() {
        self.jinit_Object_0();
        self.initFields_EmailData();
        self;
    }
}


JR.register('org::allbinary::logic::communication::smtp::EmailData', org::allbinary::logic::communication::smtp::EmailData);

