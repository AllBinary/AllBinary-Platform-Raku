# Generated Code Do Not Modify
# package org.allbinary.globals
use v6.d;
need JR;
need java::lang::Object;
my $jci_GLOBALS2;
my $jsf_GLOBALS2__GETCURRENTLOCATION = 'Get Current Location';
my $jsf_GLOBALS2__GETCURRENTHOMELOCATION = 'Get Current Home Location';
my $jsf_GLOBALS2__GENERATEALLSTORES = 'Generate All Stores';
my $jsf_GLOBALS2__LICENSEAGREEMENT = 'License Agreement';
my $jsf_GLOBALS2__CREATEDATABASES = 'Create Databases';
my $jsf_GLOBALS2__VIEWNAME = 'VIEW_NAME';
my $jsf_GLOBALS2__SETSHIPPINGTYPE = 'Set Shipping Type';
my $jsf_GLOBALS2__VIEWSUMMARY = 'View Summary';
my $jsf_GLOBALS2__SET = 'Set';
my $jsf_GLOBALS2__SELECT = 'Select';
my $jsf_GLOBALS2__SELECTNEW = 'Select New';
my $jsf_GLOBALS2__SELECTEXISTING = 'Select Existing';
my $jsf_GLOBALS2__PROCESS = 'Process';
my $jsf_GLOBALS2__LOGINSUCCESS = 'Login Successful';
my $jsf_GLOBALS2__LOGINFAILED = 'Login Failed';
my $jsf_GLOBALS2__NONE = 'None';
my $jsf_GLOBALS2__TOP = 'Top';
my $jsf_GLOBALS2__LEFT = 'Left';
my $jsf_GLOBALS2__RIGHT = 'Right';
my $jsf_GLOBALS2__BACK = 'Back';
my $jsf_GLOBALS2__BOTTOM = 'Bottom';
my $jsf_GLOBALS2__FRONT = 'Front';
my $jsf_GLOBALS2__AUTHORIZE = 'Authorize';
my $jsf_GLOBALS2__AUTHORIZEANDEVALBODY = 'Authorize AND EVAL BODY';
my $jsf_GLOBALS2__AUTHORIZEANDEVALBODYONERROR = 'Authorize AND EVAL BODY On Error';
my $jsf_GLOBALS2__AUTHORIZEORDEREVALBODYONERROR = 'Authorize Order Eval On Error';
my $jsf_GLOBALS2__AUTHORIZEFORMEVALBODYONERROR = 'Authorize Form Eval On Error';
my $jsf_GLOBALS2__AUTHORIZEORDERANDSKIPBODY = 'Authorize Order Skip';
my $jsf_GLOBALS2__AUTHORIZEORDERANDEVALBODY = 'Authorize Order Eval';
my $jsf_GLOBALS2__EDITPRICING = 'Edit Pricing';
my $jsf_GLOBALS2__UPDATEPRICING = 'Update Pricing';
my $jsf_GLOBALS2__SETPAYMENTMETHOD = 'Set Payment Method';
my $jsf_GLOBALS2__BACKUP = 'Backup';
my $jsf_GLOBALS2__RESTORE = 'Restore';
my $jsf_GLOBALS2__SUMMARY = 'Summary';
my $jsf_GLOBALS2__DESCRIPTION = 'Description';
my $jsf_GLOBALS2__IMG = 'img';
my $jsf_GLOBALS2__HREF = 'href';
my $jsf_GLOBALS2__KEYWORD = 'keyword';
my $jsf_GLOBALS2__TYPE = 'TYPE';
my $jsf_GLOBALS2__DATA = 'DATA';
my $jsf_GLOBALS2__NUM = 'NUM';
my $jsf_GLOBALS2__PRICE = 'PRICE';
my $jsf_GLOBALS2__REGISTER = 'Register';
my $jsf_GLOBALS2__CHECKOUT = 'Checkout';
my $jsf_GLOBALS2__ADMINCOMMAND = 'AdminCommand';
my $jsf_GLOBALS2__PROCESSBODYIFNOTAUTHENTICATED = 'Not Authenticated';
my $jsf_GLOBALS2__PROCESSBODYIFAUTHENTICATED = 'Authenticated';
my $jsf_GLOBALS2__PROCESSTRANSACTION = 'Process Transaction';
my $jsf_GLOBALS2__NEWPASSWORD = 'New Password';
my $jsf_GLOBALS2__CHANGEPASSWORD = 'Change Password';
my $jsf_GLOBALS2__JDBCDRIVER = 'Jdbc Driver';
my $jsf_GLOBALS2__WEBAPPPATH = 'Webapp Path';
my $jsf_GLOBALS2__AMOUNTVALUE = 'Amount Value';
my $jsf_GLOBALS2__GETORDERIDFROMSESSION = 'Get Order Id From Session';
my $jsf_GLOBALS2__SETUPPAYMENTMETHODS = 'Setup Payment Methods';
my $jsf_GLOBALS2__CANCELSTOREFRONT = 'Cancel Store Front';
my $jsf_GLOBALS2__ADJUST = 'Adjust';
my $jsf_GLOBALS2__ISASUBSET = 'Is a Subset';
my $jsf_GLOBALS2__NOTASUBSET = 'Not a Subset';
my $jsf_GLOBALS2__GENERATE = 'Generate';
my $jsf_GLOBALS2__VIEW = 'View';
my $jsf_GLOBALS2__EDIT = 'Edit';
my $jsf_GLOBALS2__NEW = 'New';
my $jsf_GLOBALS2__SEARCH = 'Search';

class org::allbinary::globals::GLOBALS2 is java::lang::Object {

    submethod TWEAK() { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; }

    method jclinit() {
        return if $jci_GLOBALS2;
        $jci_GLOBALS2 = True;
    }
    method jsget_GETCURRENTLOCATION() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__GETCURRENTLOCATION }
    method jsget_GETCURRENTHOMELOCATION() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__GETCURRENTHOMELOCATION }
    method jsget_GENERATEALLSTORES() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__GENERATEALLSTORES }
    method jsget_LICENSEAGREEMENT() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__LICENSEAGREEMENT }
    method jsget_CREATEDATABASES() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__CREATEDATABASES }
    method jsget_VIEWNAME() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__VIEWNAME }
    method jsget_SETSHIPPINGTYPE() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__SETSHIPPINGTYPE }
    method jsget_VIEWSUMMARY() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__VIEWSUMMARY }
    method jsget_SET() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__SET }
    method jsget_SELECT() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__SELECT }
    method jsget_SELECTNEW() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__SELECTNEW }
    method jsget_SELECTEXISTING() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__SELECTEXISTING }
    method jsget_PROCESS() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__PROCESS }
    method jsget_LOGINSUCCESS() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__LOGINSUCCESS }
    method jsget_LOGINFAILED() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__LOGINFAILED }
    method jsget_NONE() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__NONE }
    method jsget_TOP() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__TOP }
    method jsget_LEFT() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__LEFT }
    method jsget_RIGHT() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__RIGHT }
    method jsget_BACK() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__BACK }
    method jsget_BOTTOM() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__BOTTOM }
    method jsget_FRONT() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__FRONT }
    method jsget_AUTHORIZE() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__AUTHORIZE }
    method jsget_AUTHORIZEANDEVALBODY() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__AUTHORIZEANDEVALBODY }
    method jsget_AUTHORIZEANDEVALBODYONERROR() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__AUTHORIZEANDEVALBODYONERROR }
    method jsget_AUTHORIZEORDEREVALBODYONERROR() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__AUTHORIZEORDEREVALBODYONERROR }
    method jsget_AUTHORIZEFORMEVALBODYONERROR() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__AUTHORIZEFORMEVALBODYONERROR }
    method jsget_AUTHORIZEORDERANDSKIPBODY() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__AUTHORIZEORDERANDSKIPBODY }
    method jsget_AUTHORIZEORDERANDEVALBODY() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__AUTHORIZEORDERANDEVALBODY }
    method jsget_EDITPRICING() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__EDITPRICING }
    method jsget_UPDATEPRICING() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__UPDATEPRICING }
    method jsget_SETPAYMENTMETHOD() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__SETPAYMENTMETHOD }
    method jsget_BACKUP() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__BACKUP }
    method jsget_RESTORE() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__RESTORE }
    method jsget_SUMMARY() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__SUMMARY }
    method jsget_DESCRIPTION() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__DESCRIPTION }
    method jsget_IMG() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__IMG }
    method jsget_HREF() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__HREF }
    method jsget_KEYWORD() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__KEYWORD }
    method jsget_TYPE() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__TYPE }
    method jsget_DATA() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__DATA }
    method jsget_NUM() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__NUM }
    method jsget_PRICE() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__PRICE }
    method jsget_REGISTER() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__REGISTER }
    method jsget_CHECKOUT() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__CHECKOUT }
    method jsget_ADMINCOMMAND() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__ADMINCOMMAND }
    method jsget_PROCESSBODYIFNOTAUTHENTICATED() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__PROCESSBODYIFNOTAUTHENTICATED }
    method jsget_PROCESSBODYIFAUTHENTICATED() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__PROCESSBODYIFAUTHENTICATED }
    method jsget_PROCESSTRANSACTION() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__PROCESSTRANSACTION }
    method jsget_NEWPASSWORD() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__NEWPASSWORD }
    method jsget_CHANGEPASSWORD() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__CHANGEPASSWORD }
    method jsget_JDBCDRIVER() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__JDBCDRIVER }
    method jsget_WEBAPPPATH() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__WEBAPPPATH }
    method jsget_AMOUNTVALUE() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__AMOUNTVALUE }
    method jsget_GETORDERIDFROMSESSION() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__GETORDERIDFROMSESSION }
    method jsget_SETUPPAYMENTMETHODS() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__SETUPPAYMENTMETHODS }
    method jsget_CANCELSTOREFRONT() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__CANCELSTOREFRONT }
    method jsget_ADJUST() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__ADJUST }
    method jsget_ISASUBSET() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__ISASUBSET }
    method jsget_NOTASUBSET() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__NOTASUBSET }
    method jsget_GENERATE() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__GENERATE }
    method jsget_VIEW() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__VIEW }
    method jsget_EDIT() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__EDIT }
    method jsget_NEW() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__NEW }
    method jsget_SEARCH() is rw { $jci_GLOBALS2 or org::allbinary::globals::GLOBALS2.jclinit; $jsf_GLOBALS2__SEARCH }

    method initFields_GLOBALS2() {
        self;
    }

    method jinit_GLOBALS2_0() {
        self.jinit_Object_0();
        self.initFields_GLOBALS2();
        self;
    }
}


JR.register('org::allbinary::globals::GLOBALS2', org::allbinary::globals::GLOBALS2);

