# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.event
use v6.d;
need JR;
need java::lang::Object;
my $jci_UserEmailEventNameData;
my $jsf_UserEmailEventNameData__userNameEvenNameHashMap = Any;
my $jsf_UserEmailEventNameData__nextId = 0;
my $jsf_UserEmailEventNameData__INSTALLER = Any;
my $jsf_UserEmailEventNameData__EXCEPTION = Any;
my $jsf_UserEmailEventNameData__LOGGEDEXCEPTION = Any;
my $jsf_UserEmailEventNameData__ERROR = Any;
my $jsf_UserEmailEventNameData__OUTOFMEMORY = Any;
my $jsf_UserEmailEventNameData__ADMINGENERATINGSTATICPAGES = Any;
my $jsf_UserEmailEventNameData__STOREERROROCCURRED = Any;
my $jsf_UserEmailEventNameData__STOREOUTOFMEMORY = Any;
my $jsf_UserEmailEventNameData__STORECREATED = Any;
my $jsf_UserEmailEventNameData__STOREOPENED = Any;
my $jsf_UserEmailEventNameData__STORECLOSED = Any;
my $jsf_UserEmailEventNameData__STOREGENERATINGSTATICPAGES = Any;
my $jsf_UserEmailEventNameData__PRODUCTISOUT = Any;
my $jsf_UserEmailEventNameData__PRODUCTISAVAILABLE = Any;
my $jsf_UserEmailEventNameData__PRODUCTISOLD = Any;
my $jsf_UserEmailEventNameData__PRODUCTISONSALE = Any;
my $jsf_UserEmailEventNameData__PRODUCTSALEISOVER = Any;
my $jsf_UserEmailEventNameData__ORDERPREPROCESSING = Any;
my $jsf_UserEmailEventNameData__ORDERPROCESSING = Any;
my $jsf_UserEmailEventNameData__ORDERCANCELLED = Any;
my $jsf_UserEmailEventNameData__ORDERPARTIALLYSHIPPED = Any;
my $jsf_UserEmailEventNameData__ORDERSHIPPED = Any;
my $jsf_UserEmailEventNameData__QUOTEREQUEST = Any;
my $jsf_UserEmailEventNameData__NEWPASSWORD = Any;

class org::allbinary::logic::communication::smtp::event::UserEmailEventNameData is java::lang::Object {
    has $.jf_eventNameId is rw = 0;
    has $.jf_eventHandlerName is rw = Any;

    submethod TWEAK() { $jci_UserEmailEventNameData or org::allbinary::logic::communication::smtp::event::UserEmailEventNameData.jclinit; }

    method jclinit() {
        return if $jci_UserEmailEventNameData;
        $jci_UserEmailEventNameData = True;
        $jsf_UserEmailEventNameData__userNameEvenNameHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $jsf_UserEmailEventNameData__INSTALLER = JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').new.jinit_UserEmailEventNameData_1('Installer');
        $jsf_UserEmailEventNameData__EXCEPTION = JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').new.jinit_UserEmailEventNameData_1('Exception');
        $jsf_UserEmailEventNameData__LOGGEDEXCEPTION = JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').new.jinit_UserEmailEventNameData_1('Logged Exception');
        $jsf_UserEmailEventNameData__ERROR = JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').new.jinit_UserEmailEventNameData_1('Error');
        $jsf_UserEmailEventNameData__OUTOFMEMORY = JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').new.jinit_UserEmailEventNameData_1('Out Of Memory Error');
        $jsf_UserEmailEventNameData__ADMINGENERATINGSTATICPAGES = JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').new.jinit_UserEmailEventNameData_1('Admin Generating Static Pages');
        $jsf_UserEmailEventNameData__STOREERROROCCURRED = JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').new.jinit_UserEmailEventNameData_1('Store Error Occurred');
        $jsf_UserEmailEventNameData__STOREOUTOFMEMORY = JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').new.jinit_UserEmailEventNameData_1('Store Out Of Memory Error');
        $jsf_UserEmailEventNameData__STORECREATED = JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').new.jinit_UserEmailEventNameData_1('Store Created');
        $jsf_UserEmailEventNameData__STOREOPENED = JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').new.jinit_UserEmailEventNameData_1('Store Opened');
        $jsf_UserEmailEventNameData__STORECLOSED = JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').new.jinit_UserEmailEventNameData_1('Store Closed');
        $jsf_UserEmailEventNameData__STOREGENERATINGSTATICPAGES = JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').new.jinit_UserEmailEventNameData_1('Store Generating Static Pages');
        $jsf_UserEmailEventNameData__PRODUCTISOUT = JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').new.jinit_UserEmailEventNameData_1('Product Is Out');
        $jsf_UserEmailEventNameData__PRODUCTISAVAILABLE = JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').new.jinit_UserEmailEventNameData_1('Product Is Available');
        $jsf_UserEmailEventNameData__PRODUCTISOLD = JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').new.jinit_UserEmailEventNameData_1('Product Is Old');
        $jsf_UserEmailEventNameData__PRODUCTISONSALE = JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').new.jinit_UserEmailEventNameData_1('Product Is On Sale');
        $jsf_UserEmailEventNameData__PRODUCTSALEISOVER = JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').new.jinit_UserEmailEventNameData_1('Product Sale Is Over');
        $jsf_UserEmailEventNameData__ORDERPREPROCESSING = JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').new.jinit_UserEmailEventNameData_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PREPROCESSING);
        $jsf_UserEmailEventNameData__ORDERPROCESSING = JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').new.jinit_UserEmailEventNameData_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PROCESSING);
        $jsf_UserEmailEventNameData__ORDERCANCELLED = JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').new.jinit_UserEmailEventNameData_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_CANCELLED);
        $jsf_UserEmailEventNameData__ORDERPARTIALLYSHIPPED = JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').new.jinit_UserEmailEventNameData_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PARTIALLYSHIPPED);
        $jsf_UserEmailEventNameData__ORDERSHIPPED = JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').new.jinit_UserEmailEventNameData_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SHIPPED);
        $jsf_UserEmailEventNameData__QUOTEREQUEST = JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').new.jinit_UserEmailEventNameData_1('Quote Request');
        $jsf_UserEmailEventNameData__NEWPASSWORD = JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').new.jinit_UserEmailEventNameData_1('New Password');
    }
    method jsget_userNameEvenNameHashMap() is rw { $jci_UserEmailEventNameData or org::allbinary::logic::communication::smtp::event::UserEmailEventNameData.jclinit; $jsf_UserEmailEventNameData__userNameEvenNameHashMap }
    method jsget_nextId() is rw { $jci_UserEmailEventNameData or org::allbinary::logic::communication::smtp::event::UserEmailEventNameData.jclinit; $jsf_UserEmailEventNameData__nextId }
    method jsget_INSTALLER() is rw { $jci_UserEmailEventNameData or org::allbinary::logic::communication::smtp::event::UserEmailEventNameData.jclinit; $jsf_UserEmailEventNameData__INSTALLER }
    method jsget_EXCEPTION() is rw { $jci_UserEmailEventNameData or org::allbinary::logic::communication::smtp::event::UserEmailEventNameData.jclinit; $jsf_UserEmailEventNameData__EXCEPTION }
    method jsget_LOGGEDEXCEPTION() is rw { $jci_UserEmailEventNameData or org::allbinary::logic::communication::smtp::event::UserEmailEventNameData.jclinit; $jsf_UserEmailEventNameData__LOGGEDEXCEPTION }
    method jsget_ERROR() is rw { $jci_UserEmailEventNameData or org::allbinary::logic::communication::smtp::event::UserEmailEventNameData.jclinit; $jsf_UserEmailEventNameData__ERROR }
    method jsget_OUTOFMEMORY() is rw { $jci_UserEmailEventNameData or org::allbinary::logic::communication::smtp::event::UserEmailEventNameData.jclinit; $jsf_UserEmailEventNameData__OUTOFMEMORY }
    method jsget_ADMINGENERATINGSTATICPAGES() is rw { $jci_UserEmailEventNameData or org::allbinary::logic::communication::smtp::event::UserEmailEventNameData.jclinit; $jsf_UserEmailEventNameData__ADMINGENERATINGSTATICPAGES }
    method jsget_STOREERROROCCURRED() is rw { $jci_UserEmailEventNameData or org::allbinary::logic::communication::smtp::event::UserEmailEventNameData.jclinit; $jsf_UserEmailEventNameData__STOREERROROCCURRED }
    method jsget_STOREOUTOFMEMORY() is rw { $jci_UserEmailEventNameData or org::allbinary::logic::communication::smtp::event::UserEmailEventNameData.jclinit; $jsf_UserEmailEventNameData__STOREOUTOFMEMORY }
    method jsget_STORECREATED() is rw { $jci_UserEmailEventNameData or org::allbinary::logic::communication::smtp::event::UserEmailEventNameData.jclinit; $jsf_UserEmailEventNameData__STORECREATED }
    method jsget_STOREOPENED() is rw { $jci_UserEmailEventNameData or org::allbinary::logic::communication::smtp::event::UserEmailEventNameData.jclinit; $jsf_UserEmailEventNameData__STOREOPENED }
    method jsget_STORECLOSED() is rw { $jci_UserEmailEventNameData or org::allbinary::logic::communication::smtp::event::UserEmailEventNameData.jclinit; $jsf_UserEmailEventNameData__STORECLOSED }
    method jsget_STOREGENERATINGSTATICPAGES() is rw { $jci_UserEmailEventNameData or org::allbinary::logic::communication::smtp::event::UserEmailEventNameData.jclinit; $jsf_UserEmailEventNameData__STOREGENERATINGSTATICPAGES }
    method jsget_PRODUCTISOUT() is rw { $jci_UserEmailEventNameData or org::allbinary::logic::communication::smtp::event::UserEmailEventNameData.jclinit; $jsf_UserEmailEventNameData__PRODUCTISOUT }
    method jsget_PRODUCTISAVAILABLE() is rw { $jci_UserEmailEventNameData or org::allbinary::logic::communication::smtp::event::UserEmailEventNameData.jclinit; $jsf_UserEmailEventNameData__PRODUCTISAVAILABLE }
    method jsget_PRODUCTISOLD() is rw { $jci_UserEmailEventNameData or org::allbinary::logic::communication::smtp::event::UserEmailEventNameData.jclinit; $jsf_UserEmailEventNameData__PRODUCTISOLD }
    method jsget_PRODUCTISONSALE() is rw { $jci_UserEmailEventNameData or org::allbinary::logic::communication::smtp::event::UserEmailEventNameData.jclinit; $jsf_UserEmailEventNameData__PRODUCTISONSALE }
    method jsget_PRODUCTSALEISOVER() is rw { $jci_UserEmailEventNameData or org::allbinary::logic::communication::smtp::event::UserEmailEventNameData.jclinit; $jsf_UserEmailEventNameData__PRODUCTSALEISOVER }
    method jsget_ORDERPREPROCESSING() is rw { $jci_UserEmailEventNameData or org::allbinary::logic::communication::smtp::event::UserEmailEventNameData.jclinit; $jsf_UserEmailEventNameData__ORDERPREPROCESSING }
    method jsget_ORDERPROCESSING() is rw { $jci_UserEmailEventNameData or org::allbinary::logic::communication::smtp::event::UserEmailEventNameData.jclinit; $jsf_UserEmailEventNameData__ORDERPROCESSING }
    method jsget_ORDERCANCELLED() is rw { $jci_UserEmailEventNameData or org::allbinary::logic::communication::smtp::event::UserEmailEventNameData.jclinit; $jsf_UserEmailEventNameData__ORDERCANCELLED }
    method jsget_ORDERPARTIALLYSHIPPED() is rw { $jci_UserEmailEventNameData or org::allbinary::logic::communication::smtp::event::UserEmailEventNameData.jclinit; $jsf_UserEmailEventNameData__ORDERPARTIALLYSHIPPED }
    method jsget_ORDERSHIPPED() is rw { $jci_UserEmailEventNameData or org::allbinary::logic::communication::smtp::event::UserEmailEventNameData.jclinit; $jsf_UserEmailEventNameData__ORDERSHIPPED }
    method jsget_QUOTEREQUEST() is rw { $jci_UserEmailEventNameData or org::allbinary::logic::communication::smtp::event::UserEmailEventNameData.jclinit; $jsf_UserEmailEventNameData__QUOTEREQUEST }
    method jsget_NEWPASSWORD() is rw { $jci_UserEmailEventNameData or org::allbinary::logic::communication::smtp::event::UserEmailEventNameData.jclinit; $jsf_UserEmailEventNameData__NEWPASSWORD }

    method initFields_UserEmailEventNameData() {
        self;
    }
    method jinit_UserEmailEventNameData_1($eventHandlerName is copy) {
        self.jinit_Object_0();
        self.initFields_UserEmailEventNameData();
        $!jf_eventHandlerName = $eventHandlerName;
        self.initNextId_0();
        $jsf_UserEmailEventNameData__userNameEvenNameHashMap.put_2($!jf_eventHandlerName, self);
        self;
    }
    method initNextId_0() {
        $!jf_eventNameId = $jsf_UserEmailEventNameData__nextId;
        JR.inc('INT', $jsf_UserEmailEventNameData__nextId, 1);
    }
    method isEvent_1($userEmailEventNameString is copy) {
        return $jsf_UserEmailEventNameData__userNameEvenNameHashMap.containsKey_1($userEmailEventNameString);
    }
    method getInstance_1($userEmailEventNameString is copy) {
        $jci_UserEmailEventNameData or org::allbinary::logic::communication::smtp::event::UserEmailEventNameData.jclinit;
        my $userEmailEventNameData = $jsf_UserEmailEventNameData__userNameEvenNameHashMap.get_1($userEmailEventNameString);
        if ((!($userEmailEventNameData).defined)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_0());
        } else {
            return $userEmailEventNameData;
        }
    }
    method toString_0() {
        return $!jf_eventHandlerName;
    }
}


JR.register('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData', org::allbinary::logic::communication::smtp::event::UserEmailEventNameData);

