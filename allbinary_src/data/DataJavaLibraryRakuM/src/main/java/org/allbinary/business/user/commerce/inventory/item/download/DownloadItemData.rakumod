# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item.download
use v6.d;
need JR;
need java::lang::Object;
my $jci_DownloadItemData;
my $jsf_DownloadItemData__NAME = 'DOWNLOADITEM_NAME';
my $jsf_DownloadItemData__ID = 'DOWNLOADITEM_ID';
my $jsf_DownloadItemData__SYSTEM = 'DOWNLOADITEM_SYSTEM';
my $jsf_DownloadItemData__PLATFORM = 'DOWNLOADITEM_PLATFORM';
my $jsf_DownloadItemData__SPECIAL_NAME = 'DOWNLOADITEM_SPECIAL_NAME';
my $jsf_DownloadItemData__VERSION = 'DOWNLOADITEM_VERSION';
my $jsf_DownloadItemData__CHANGES = 'DOWNLOADITEM_CHANGES';
my $jsf_DownloadItemData__LICENSE_FILE = 'DOWNLOADITEM_LICENSE_FILE';
my $jsf_DownloadItemData__FILE = 'DOWNLOADITEM_FILE';
my $jsf_DownloadItemData__EXTRA_FILES = 'DOWNLOADITEM_EXTRA_FILES';
my $jsf_DownloadItemData__SIZE = 'DOWNLOADITEM_SIZE';
my $jsf_DownloadItemData__VALID_TIME = 'DOWNLOADITEM_VALID_TIME';
my $jsf_DownloadItemData__VALID_TIME_YEARS = 'DOWNLOADITEM_VALID_TIME_YEAR';
my $jsf_DownloadItemData__VALID_TIME_MONTHS = 'DOWNLOADITEM_VALID_TIME_MONTH';
my $jsf_DownloadItemData__VALID_TIME_DAYS = 'DOWNLOADITEM_VALID_TIME_DAY';
my $jsf_DownloadItemData__VALID_TIME_HOURS = 'DOWNLOADITEM_VALID_TIME_HOUR';
my $jsf_DownloadItemData__VALID_TIME_MINUTES = 'DOWNLOADITEM_VALID_TIME_MINUTES';
my $jsf_DownloadItemData__VALID_TIME_SECONDS = 'DOWNLOADITEM_VALID_TIME_SECONDS';
my $jsf_DownloadItemData__RETRIES = 'DOWNLOADITEM_RETRIES';

class org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData is java::lang::Object {

    submethod TWEAK() { $jci_DownloadItemData or org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData.jclinit; }

    method jclinit() {
        return if $jci_DownloadItemData;
        $jci_DownloadItemData = True;
    }
    method jsget_NAME() is rw { $jci_DownloadItemData or org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData.jclinit; $jsf_DownloadItemData__NAME }
    method jsget_ID() is rw { $jci_DownloadItemData or org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData.jclinit; $jsf_DownloadItemData__ID }
    method jsget_SYSTEM() is rw { $jci_DownloadItemData or org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData.jclinit; $jsf_DownloadItemData__SYSTEM }
    method jsget_PLATFORM() is rw { $jci_DownloadItemData or org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData.jclinit; $jsf_DownloadItemData__PLATFORM }
    method jsget_SPECIAL_NAME() is rw { $jci_DownloadItemData or org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData.jclinit; $jsf_DownloadItemData__SPECIAL_NAME }
    method jsget_VERSION() is rw { $jci_DownloadItemData or org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData.jclinit; $jsf_DownloadItemData__VERSION }
    method jsget_CHANGES() is rw { $jci_DownloadItemData or org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData.jclinit; $jsf_DownloadItemData__CHANGES }
    method jsget_LICENSE_FILE() is rw { $jci_DownloadItemData or org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData.jclinit; $jsf_DownloadItemData__LICENSE_FILE }
    method jsget_FILE() is rw { $jci_DownloadItemData or org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData.jclinit; $jsf_DownloadItemData__FILE }
    method jsget_EXTRA_FILES() is rw { $jci_DownloadItemData or org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData.jclinit; $jsf_DownloadItemData__EXTRA_FILES }
    method jsget_SIZE() is rw { $jci_DownloadItemData or org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData.jclinit; $jsf_DownloadItemData__SIZE }
    method jsget_VALID_TIME() is rw { $jci_DownloadItemData or org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData.jclinit; $jsf_DownloadItemData__VALID_TIME }
    method jsget_VALID_TIME_YEARS() is rw { $jci_DownloadItemData or org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData.jclinit; $jsf_DownloadItemData__VALID_TIME_YEARS }
    method jsget_VALID_TIME_MONTHS() is rw { $jci_DownloadItemData or org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData.jclinit; $jsf_DownloadItemData__VALID_TIME_MONTHS }
    method jsget_VALID_TIME_DAYS() is rw { $jci_DownloadItemData or org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData.jclinit; $jsf_DownloadItemData__VALID_TIME_DAYS }
    method jsget_VALID_TIME_HOURS() is rw { $jci_DownloadItemData or org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData.jclinit; $jsf_DownloadItemData__VALID_TIME_HOURS }
    method jsget_VALID_TIME_MINUTES() is rw { $jci_DownloadItemData or org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData.jclinit; $jsf_DownloadItemData__VALID_TIME_MINUTES }
    method jsget_VALID_TIME_SECONDS() is rw { $jci_DownloadItemData or org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData.jclinit; $jsf_DownloadItemData__VALID_TIME_SECONDS }
    method jsget_RETRIES() is rw { $jci_DownloadItemData or org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData.jclinit; $jsf_DownloadItemData__RETRIES }

    method initFields_DownloadItemData() {
        self;
    }

    method jinit_DownloadItemData_0() {
        self.jinit_Object_0();
        self.initFields_DownloadItemData();
        self;
    }
}


JR.register('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData);

