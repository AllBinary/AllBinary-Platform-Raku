# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront
use v6.d;
need JR;
need java::lang::Object;
my $jci_StoreFrontData;
my $jsf_StoreFrontData__instance = Any;

class org::allbinary::business::context::modules::storefront::StoreFrontData is java::lang::Object {
    has $.jf_CANCEL is rw = Any;
    has $.jf_SELECT is rw = Any;
    has $.jf_INSTALL is rw = Any;
    has $.jf_INSTALL_COMPLETE is rw = Any;
    has $.jf_NAME is rw = Any;
    has $.jf_CURRENTHOSTNAME is rw = Any;
    has $.jf_CURRENTHOSTNAMEPATH is rw = Any;
    has $.jf_CURRENTHOMEHOSTNAME is rw = Any;
    has $.jf_CURRENTHOMEHOSTNAMEPATH is rw = Any;
    has $.jf_HOMEHOSTNAME is rw = Any;
    has $.jf_HOMEHOSTNAMEPATH is rw = Any;
    has $.jf_HOSTNAME is rw = Any;
    has $.jf_HOSTNAMEPATH is rw = Any;
    has $.jf_TESTHOMEHOSTNAME is rw = Any;
    has $.jf_TESTHOMEHOSTNAMEPATH is rw = Any;
    has $.jf_TESTHOSTNAME is rw = Any;
    has $.jf_TESTHOSTNAMEPATH is rw = Any;
    has $.jf_IMAGEPATH is rw = Any;
    has $.jf_STATICPATH is rw = Any;
    has $.jf_CATEGORYPATH is rw = Any;
    has $.jf_INVENTORYCONTROL is rw = Any;
    has $.jf_CONFIGURATION is rw = Any;
    has $.jf_SUBSTORES is rw = Any;
    has $.jf_TAGLOCATION is rw = Any;
    has $.jf_PACKAGELOCATION is rw = Any;
    has $.jf_FTP is rw = Any;
    has $.jf_FTPPATH is rw = Any;
    has $.jf_FTPUSERNAME is rw = Any;
    has $.jf_FTPPASSWORD is rw = Any;
    has $.jf_TESTFTP is rw = Any;
    has $.jf_TESTFTPPATH is rw = Any;
    has $.jf_TESTFTPUSERNAME is rw = Any;
    has $.jf_TESTFTPPASSWORD is rw = Any;
    has $.jf_SELECTSTORENAME is rw = Any;

    submethod TWEAK() { $jci_StoreFrontData or org::allbinary::business::context::modules::storefront::StoreFrontData.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontData;
        $jci_StoreFrontData = True;
        $jsf_StoreFrontData__instance = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').new.jinit_StoreFrontData_0();
    }
    method jsget_instance() is rw { $jci_StoreFrontData or org::allbinary::business::context::modules::storefront::StoreFrontData.jclinit; $jsf_StoreFrontData__instance }

    method initFields_StoreFrontData() {
        $!jf_CANCEL = 'Cancel Store Front';
        $!jf_SELECT = 'Select Store Front';
        $!jf_INSTALL = 'Install Store Front';
        $!jf_INSTALL_COMPLETE = 'Install Store Front Complete';
        $!jf_NAME = 'STOREFRONT_NAME';
        $!jf_CURRENTHOSTNAME = 'STOREFRONT_CURRENTHOSTNAME';
        $!jf_CURRENTHOSTNAMEPATH = 'STOREFRONT_CURRENTHOSTNAMEPATH';
        $!jf_CURRENTHOMEHOSTNAME = 'STOREFRONT_CURRENTHOMEHOSTNAME';
        $!jf_CURRENTHOMEHOSTNAMEPATH = 'STOREFRONT_CURRENTHOMEHOSTNAMEPATH';
        $!jf_HOMEHOSTNAME = 'STOREFRONT_HOMEHOSTNAME';
        $!jf_HOMEHOSTNAMEPATH = 'STOREFRONT_HOMEHOSTNAMEPATH';
        $!jf_HOSTNAME = 'STOREFRONT_HOSTNAME';
        $!jf_HOSTNAMEPATH = 'STOREFRONT_HOSTNAMEPATH';
        $!jf_TESTHOMEHOSTNAME = 'STOREFRONT_TESTHOMEHOSTNAME';
        $!jf_TESTHOMEHOSTNAMEPATH = 'STOREFRONT_TESTHOMEHOSTNAMEPATH';
        $!jf_TESTHOSTNAME = 'STOREFRONT_TESTHOSTNAME';
        $!jf_TESTHOSTNAMEPATH = 'STOREFRONT_TESTHOSTNAMEPATH';
        $!jf_IMAGEPATH = 'STOREFRONT_IMAGEPATH';
        $!jf_STATICPATH = 'STOREFRONT_STATICPATH';
        $!jf_CATEGORYPATH = 'STOREFRONT_CATEGORYPATH';
        $!jf_INVENTORYCONTROL = 'STOREFRONT_INVENTORYCONTROL';
        $!jf_CONFIGURATION = 'STOREFRONT_CONFIGURATION';
        $!jf_SUBSTORES = 'STOREFRONT_SUBSTORES';
        $!jf_TAGLOCATION = 'STOREFRONT_TAGLOCATION';
        $!jf_PACKAGELOCATION = 'STOREFRONT_PACKAGELOCATION';
        $!jf_FTP = 'STOREFRONT_FTP';
        $!jf_FTPPATH = 'STOREFRONT_FTPPATH';
        $!jf_FTPUSERNAME = 'STOREFRONT_FTPUSERNAME';
        $!jf_FTPPASSWORD = 'STOREFRONT_FTPPASSWORD';
        $!jf_TESTFTP = 'STOREFRONT_TESTFTP';
        $!jf_TESTFTPPATH = 'STOREFRONT_TESTFTPPATH';
        $!jf_TESTFTPUSERNAME = 'STOREFRONT_TESTFTPUSERNAME';
        $!jf_TESTFTPPASSWORD = 'STOREFRONT_TESTFTPPASSWORD';
        $!jf_SELECTSTORENAME = 'STOREFRONT_SELECTSTORENAME';
        self;
    }

    method jinit_StoreFrontData_0() {
        self.jinit_Object_0();
        self.initFields_StoreFrontData();
        self;
    }
    method getInstance_0() {
        $jci_StoreFrontData or org::allbinary::business::context::modules::storefront::StoreFrontData.jclinit;
        return $jsf_StoreFrontData__instance;
    }
}


JR.register('org::allbinary::business::context::modules::storefront::StoreFrontData', org::allbinary::business::context::modules::storefront::StoreFrontData);

