# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item.download
use v6.d;
need JR;
need java::lang::Object;
my $jci_DownloadableItem;

class org::allbinary::business::user::commerce::inventory::item::download::DownloadableItem is java::lang::Object {
    has $.jf_id is rw = Any;
    has $.jf_basicItemId is rw = Any;
    has $.jf_enabled is rw = Any;
    has $.jf_system is rw = Any;
    has $.jf_platform is rw = Any;
    has $.jf_specialName is rw = Any;
    has $.jf_version is rw = Any;
    has $.jf_changes is rw = Any;
    has $.jf_licenseFile is rw = Any;
    has $.jf_file is rw = Any;
    has $.jf_size is rw = Any;
    has $.jf_validTime is rw = Any;
    has $.jf_retries is rw = Any;

    submethod TWEAK() { $jci_DownloadableItem or org::allbinary::business::user::commerce::inventory::item::download::DownloadableItem.jclinit; }

    method jclinit() {
        return if $jci_DownloadableItem;
        $jci_DownloadableItem = True;
    }

    method initFields_DownloadableItem() {
        self;
    }
    multi method jinit_DownloadableItem_1($id is copy where { !.defined || $_ ~~ Str }) {
        self.jinit_Object_0();
        self.initFields_DownloadableItem();
        my $EMPTY_STRING = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_id = JR.c('org::allbinary::data::generator::ProductIdGenerator').new.jinit_ProductIdGenerator_0().getNext_0();
        $!jf_basicItemId = $id;
        $!jf_enabled = JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_YES;
        $!jf_system = 'Java';
        $!jf_platform = 'Android';
        $!jf_specialName = $EMPTY_STRING;
        $!jf_version = $EMPTY_STRING;
        $!jf_changes = $EMPTY_STRING;
        $!jf_licenseFile = $EMPTY_STRING;
        $!jf_file = $EMPTY_STRING;
        $!jf_size = JR.c('java::lang::Long').valueOf_1(0);
        $!jf_validTime = JR.c('java::lang::Long').valueOf_1(0);
        $!jf_retries = $EMPTY_STRING;
        self;
    }
    multi method jinit_DownloadableItem_1($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        self.jinit_Object_0();
        self.initFields_DownloadableItem();
        $!jf_id = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_ID);
        $!jf_basicItemId = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemData').getInstance_0().jf_ID);
        $!jf_enabled = $hashMap.get_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_ENABLE);
        $!jf_system = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_SYSTEM);
        $!jf_platform = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_PLATFORM);
        $!jf_specialName = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_SPECIAL_NAME);
        $!jf_version = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_VERSION);
        $!jf_changes = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_CHANGES);
        $!jf_licenseFile = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_LICENSE_FILE);
        $!jf_file = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_FILE);
        my $value = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_SIZE);
        if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($value))) {
            $!jf_size = JR.c('java::lang::Long').valueOf_1($value);
        } else {
            $!jf_size = 0;
        }
        my $validTime = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_VALID_TIME);
        if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($validTime))) {
            $!jf_validTime = JR.c('java::lang::Long').valueOf_1($validTime);
        } else {
            my $totalYears = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_VALID_TIME_YEARS);
            my $totalMonths = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_VALID_TIME_MONTHS);
            my $totalDays = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_VALID_TIME_DAYS);
            my $totalHours = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_VALID_TIME_HOURS);
            my $totalMinutes = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_VALID_TIME_MINUTES);
            my $totalSeconds = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_VALID_TIME_SECONDS);
            my $totalTime = JR.c('org::allbinary::time::TimeUtil').getInstance_0().getTotalTime_6($totalYears, $totalMonths, $totalDays, $totalHours, $totalMinutes, $totalSeconds);
            $!jf_validTime = $totalTime;
        }
        $!jf_retries = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_RETRIES);
        self;
    }
    method toVector_0() {
        my $calendar = JR.c('java::util::Calendar').getInstance_0();
        my $time = $calendar.getTimeInMillis_0().toString_0();
        my $values = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $values.add_1(self.getId_0());
        $values.add_1($!jf_basicItemId);
        $values.add_1($!jf_enabled);
        $values.add_1(self.getSpecialName_0());
        $values.add_1(self.getVersion_0());
        $values.add_1(self.getChanges_0());
        $values.add_1(self.getSystem_0());
        $values.add_1(self.getPlatform_0());
        $values.add_1(self.getLicenseFile_0());
        $values.add_1(self.getFile_0());
        $values.add_1(self.getSize_0().toString_0());
        $values.add_1(self.getValidTime_0().toString_0());
        $values.add_1(self.getRetries_0());
        $values.add_1($time);
        $values.add_1($time);
        return $values;
    }
    method toHashMap_0() {
        my $values = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_ID, self.getId_0());
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemData').getInstance_0().jf_ID, $!jf_basicItemId);
        $values.put_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_ENABLE, $!jf_enabled);
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_SYSTEM, self.getSystem_0());
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_PLATFORM, self.getPlatform_0());
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_SPECIAL_NAME, self.getSpecialName_0());
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_VERSION, self.getVersion_0());
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_CHANGES, self.getChanges_0());
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_LICENSE_FILE, self.getLicenseFile_0());
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_FILE, self.getFile_0());
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_SIZE, self.getSize_0().toString_0());
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_VALID_TIME, self.getValidTime_0().toString_0());
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_RETRIES, self.getRetries_0());
        my $calendar = JR.c('java::util::Calendar').getInstance_0();
        my $time = JR.newString($calendar.getTimeInMillis_0().toString_0());
        $values.put_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED, $time);
        return $values;
    }
    method getId_0() {
        return $!jf_id;
    }
    method getSystem_0() {
        return $!jf_system;
    }
    method getPlatform_0() {
        return $!jf_platform;
    }
    method getSpecialName_0() {
        return $!jf_specialName;
    }
    method getVersion_0() {
        return $!jf_version;
    }
    method getChanges_0() {
        return $!jf_changes;
    }
    method getLicenseFile_0() {
        return $!jf_licenseFile;
    }
    method getFile_0() {
        return $!jf_file;
    }
    method getSize_0() {
        return $!jf_size;
    }
    method getValidTime_0() {
        return $!jf_validTime;
    }
    method getRetries_0() {
        return $!jf_retries;
    }
}


JR.register('org::allbinary::business::user::commerce::inventory::item::download::DownloadableItem', org::allbinary::business::user::commerce::inventory::item::download::DownloadableItem);

