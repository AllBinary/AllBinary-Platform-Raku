# Generated Code Do Not Modify
# package org.allbinary.business.user
use v6.d;
need JR;
need java::lang::Object;
my $jci_UserData;
my $jsf_UserData__MAXLEN = 250;
my $jsf_UserData__NAME = 'USER_NAME';
my $jsf_UserData__USERNAME = 'CUSTOMER_USER_NAME';
my $jsf_UserData__PASSWORD = 'CUSTOMER_PASSWORD';
my $jsf_UserData__PREFIXNAME = 'CUSTOMER_PREFIX_NAME';
my $jsf_UserData__FIRSTNAME = 'CUSTOMER_FIRST_NAME';
my $jsf_UserData__LASTNAME = 'CUSTOMER_LAST_NAME';
my $jsf_UserData__MIDDLENAME = 'CUSTOMER_MIDDLE_NAME';
my $jsf_UserData__SUFFIXNAME = 'CUSTOMER_SUFFIX_NAME';
my $jsf_UserData__COMPANY = 'CUSTOMER_COMPANY';
my $jsf_UserData__POSITIONATCOMPANY = 'CUSTOMER_POSITION_AT_COMPANY';
my $jsf_UserData__MAINEMAIL = 'CUSTOMER_MAIN_EMAIL';
my $jsf_UserData__SECONDARYEMAIL = 'CUSTOMER_SECONDARY_EMAIL';
my $jsf_UserData__HOMEPHONE = 'CUSTOMER_HOME_PHONE';
my $jsf_UserData__CELLPHONE = 'CUSTOMER_CELL_PHONE';
my $jsf_UserData__WORKPHONE = 'CUSTOMER_WORK_PHONE';
my $jsf_UserData__OTHERCONTACT = 'CUSTOMER_OTHER_CONTACT';
my $jsf_UserData__ELECTRONICDEVICE = 'CUSTOMER_ELECTRONIC_DEVICE';
my $jsf_UserData__FAX = 'CUSTOMER_FAX';
my $jsf_UserData__SECRET = 'CUSTOMER_SECRET';
my $jsf_UserData__PERMISSIONS = 'CUSTOMER_PERMISSIONS';
my $jsf_UserData__CONFIGURATION = 'CUSTOMER_CONFIGURATION';

class org::allbinary::business::user::UserData is java::lang::Object {

    submethod TWEAK() { $jci_UserData or org::allbinary::business::user::UserData.jclinit; }

    method jclinit() {
        return if $jci_UserData;
        $jci_UserData = True;
    }
    method jsget_MAXLEN() is rw { $jci_UserData or org::allbinary::business::user::UserData.jclinit; $jsf_UserData__MAXLEN }
    method jsget_NAME() is rw { $jci_UserData or org::allbinary::business::user::UserData.jclinit; $jsf_UserData__NAME }
    method jsget_USERNAME() is rw { $jci_UserData or org::allbinary::business::user::UserData.jclinit; $jsf_UserData__USERNAME }
    method jsget_PASSWORD() is rw { $jci_UserData or org::allbinary::business::user::UserData.jclinit; $jsf_UserData__PASSWORD }
    method jsget_PREFIXNAME() is rw { $jci_UserData or org::allbinary::business::user::UserData.jclinit; $jsf_UserData__PREFIXNAME }
    method jsget_FIRSTNAME() is rw { $jci_UserData or org::allbinary::business::user::UserData.jclinit; $jsf_UserData__FIRSTNAME }
    method jsget_LASTNAME() is rw { $jci_UserData or org::allbinary::business::user::UserData.jclinit; $jsf_UserData__LASTNAME }
    method jsget_MIDDLENAME() is rw { $jci_UserData or org::allbinary::business::user::UserData.jclinit; $jsf_UserData__MIDDLENAME }
    method jsget_SUFFIXNAME() is rw { $jci_UserData or org::allbinary::business::user::UserData.jclinit; $jsf_UserData__SUFFIXNAME }
    method jsget_COMPANY() is rw { $jci_UserData or org::allbinary::business::user::UserData.jclinit; $jsf_UserData__COMPANY }
    method jsget_POSITIONATCOMPANY() is rw { $jci_UserData or org::allbinary::business::user::UserData.jclinit; $jsf_UserData__POSITIONATCOMPANY }
    method jsget_MAINEMAIL() is rw { $jci_UserData or org::allbinary::business::user::UserData.jclinit; $jsf_UserData__MAINEMAIL }
    method jsget_SECONDARYEMAIL() is rw { $jci_UserData or org::allbinary::business::user::UserData.jclinit; $jsf_UserData__SECONDARYEMAIL }
    method jsget_HOMEPHONE() is rw { $jci_UserData or org::allbinary::business::user::UserData.jclinit; $jsf_UserData__HOMEPHONE }
    method jsget_CELLPHONE() is rw { $jci_UserData or org::allbinary::business::user::UserData.jclinit; $jsf_UserData__CELLPHONE }
    method jsget_WORKPHONE() is rw { $jci_UserData or org::allbinary::business::user::UserData.jclinit; $jsf_UserData__WORKPHONE }
    method jsget_OTHERCONTACT() is rw { $jci_UserData or org::allbinary::business::user::UserData.jclinit; $jsf_UserData__OTHERCONTACT }
    method jsget_ELECTRONICDEVICE() is rw { $jci_UserData or org::allbinary::business::user::UserData.jclinit; $jsf_UserData__ELECTRONICDEVICE }
    method jsget_FAX() is rw { $jci_UserData or org::allbinary::business::user::UserData.jclinit; $jsf_UserData__FAX }
    method jsget_SECRET() is rw { $jci_UserData or org::allbinary::business::user::UserData.jclinit; $jsf_UserData__SECRET }
    method jsget_PERMISSIONS() is rw { $jci_UserData or org::allbinary::business::user::UserData.jclinit; $jsf_UserData__PERMISSIONS }
    method jsget_CONFIGURATION() is rw { $jci_UserData or org::allbinary::business::user::UserData.jclinit; $jsf_UserData__CONFIGURATION }

    method initFields_UserData() {
        self;
    }
    method jinit_UserData_0() {
        self.jinit_Object_0();
        self.initFields_UserData();
        self;
    }
}


JR.register('org::allbinary::business::user::UserData', org::allbinary::business::user::UserData);

