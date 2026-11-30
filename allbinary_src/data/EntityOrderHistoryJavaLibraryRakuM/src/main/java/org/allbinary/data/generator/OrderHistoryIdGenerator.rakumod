# Generated Code Do Not Modify
# package org.allbinary.data.generator
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::generator::UniqueIdGenerator;
my $jci_OrderHistoryIdGenerator;

class org::allbinary::data::generator::OrderHistoryIdGenerator is org::allbinary::data::generator::UniqueIdGenerator {
    has $.jf_IDFILE is rw = Any;

    submethod TWEAK() { $jci_OrderHistoryIdGenerator or org::allbinary::data::generator::OrderHistoryIdGenerator.jclinit; }

    method jclinit() {
        return if $jci_OrderHistoryIdGenerator;
        $jci_OrderHistoryIdGenerator = True;
        org::allbinary::data::generator::UniqueIdGenerator.jclinit;
    }

    method initFields_OrderHistoryIdGenerator() {
        $!jf_IDFILE = 'orderhistoryId';
        self;
    }
    method jinit_OrderHistoryIdGenerator_0() {
        self.jinit_UniqueIdGenerator_0();
        self.initFields_OrderHistoryIdGenerator();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0());
        $stringBuffer.append_1(JR.c('org::allbinary::globals::PATH_GLOBALS').getInstance_0().jf_INIT_PATH);
        $stringBuffer.append_1($!jf_IDFILE);
        $stringBuffer.append_1(JR.c('org::allbinary::data::generator::UniqueIdGenerator').jsget_EXT);
        self.org::allbinary::data::generator::UniqueIdGenerator::setFile_2($stringBuffer.toString_0(), $!jf_IDFILE);
        self;
    }
}


JR.register('org::allbinary::data::generator::OrderHistoryIdGenerator', org::allbinary::data::generator::OrderHistoryIdGenerator);

