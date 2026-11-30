# Generated Code Do Not Modify
# package org.allbinary.data.tables
use v6.d;
need JR;
need java::lang::Object;
my $jci_TableDataFactory;
my $jsf_TableDataFactory__instance = Any;

class org::allbinary::data::tables::TableDataFactory is java::lang::Object {
    has $.jf_INTEGER_MAX_VALUE_STRING is rw = Any;
    has $.jf_ZERO_STRING is rw = Any;

    submethod TWEAK() { $jci_TableDataFactory or org::allbinary::data::tables::TableDataFactory.jclinit; }

    method jclinit() {
        return if $jci_TableDataFactory;
        $jci_TableDataFactory = True;
        $jsf_TableDataFactory__instance = JR.c('org::allbinary::data::tables::TableDataFactory').new.jinit_TableDataFactory_0();
    }
    method jsget_instance() is rw { $jci_TableDataFactory or org::allbinary::data::tables::TableDataFactory.jclinit; $jsf_TableDataFactory__instance }

    method initFields_TableDataFactory() {
        $!jf_INTEGER_MAX_VALUE_STRING = JR.c('java::lang::Integer').toString_1(JR.c('java::lang::Integer').jsget_MAX_VALUE);
        $!jf_ZERO_STRING = JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_ZERO;
        self;
    }

    method jinit_TableDataFactory_0() {
        self.jinit_Object_0();
        self.initFields_TableDataFactory();
        self;
    }
    method getInstance_0() {
        $jci_TableDataFactory or org::allbinary::data::tables::TableDataFactory.jclinit;
        return $jsf_TableDataFactory__instance;
    }
}


JR.register('org::allbinary::data::tables::TableDataFactory', org::allbinary::data::tables::TableDataFactory);

