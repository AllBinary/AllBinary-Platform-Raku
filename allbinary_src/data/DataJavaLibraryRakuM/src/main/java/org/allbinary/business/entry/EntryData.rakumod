# Generated Code Do Not Modify
# package org.allbinary.business.entry
use v6.d;
need JR;
need java::lang::Object;
my $jci_EntryData;
my $jsf_EntryData__instance = Any;

class org::allbinary::business::entry::EntryData is java::lang::Object {
    has $.jf_ID is rw = Any;
    has $.jf_ENCRYPTION is rw = Any;
    has $.jf_TIMECREATED is rw = Any;
    has $.jf_LASTMODIFIED is rw = Any;
    has $.jf_DEFAULT is rw = Any;
    has $.jf_SPECIAL is rw = Any;
    has $.jf_ENABLE is rw = Any;
    has $.jf_YES is rw = Any;
    has $.jf_NO is rw = Any;

    submethod TWEAK() { $jci_EntryData or org::allbinary::business::entry::EntryData.jclinit; }

    method jclinit() {
        return if $jci_EntryData;
        $jci_EntryData = True;
        $jsf_EntryData__instance = JR.c('org::allbinary::business::entry::EntryData').new.jinit_EntryData_0();
    }
    method jsget_instance() is rw { $jci_EntryData or org::allbinary::business::entry::EntryData.jclinit; $jsf_EntryData__instance }

    method initFields_EntryData() {
        $!jf_ID = 'ENTRY_ID';
        $!jf_ENCRYPTION = 'ENTRY_ENCRYPTION';
        $!jf_TIMECREATED = 'ENTRY_TIMECREATED';
        $!jf_LASTMODIFIED = 'ENTRY_LASTMODIFIED';
        $!jf_DEFAULT = 'ENTRY_DEFAULT';
        $!jf_SPECIAL = 'ENTRY_SPECIAL';
        $!jf_ENABLE = 'ENTRY_ENABLE';
        $!jf_YES = 'Yes';
        $!jf_NO = 'No';
        self;
    }
    method getInstance_0() {
        $jci_EntryData or org::allbinary::business::entry::EntryData.jclinit;
        return $jsf_EntryData__instance;
    }
    method jinit_EntryData_0() {
        self.jinit_Object_0();
        self.initFields_EntryData();
        self;
    }
}


JR.register('org::allbinary::business::entry::EntryData', org::allbinary::business::entry::EntryData);

