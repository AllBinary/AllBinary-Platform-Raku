# Generated Code Do Not Modify
# package org.allbinary.data.generator
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::generator::UniqueIdGenerator;
my $jci_OrderItemIdGenerator;

class org::allbinary::data::generator::OrderItemIdGenerator is org::allbinary::data::generator::UniqueIdGenerator {
    has $.jf_IDFILE is rw = Any;

    submethod TWEAK() { $jci_OrderItemIdGenerator or org::allbinary::data::generator::OrderItemIdGenerator.jclinit; }

    method jclinit() {
        return if $jci_OrderItemIdGenerator;
        $jci_OrderItemIdGenerator = True;
        org::allbinary::data::generator::UniqueIdGenerator.jclinit;
    }

    method initFields_OrderItemIdGenerator() {
        $!jf_IDFILE = 'orderitemId.unq';
        self;
    }
    method jinit_OrderItemIdGenerator_0() {
        self.jinit_UniqueIdGenerator_0();
        self.initFields_OrderItemIdGenerator();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0());
        $stringBuffer.append_1(JR.c('org::allbinary::globals::PATH_GLOBALS').getInstance_0().jf_INIT_PATH);
        $stringBuffer.append_1($!jf_IDFILE);
        $stringBuffer.append_1(JR.c('org::allbinary::data::generator::UniqueIdGenerator').jsget_EXT);
        self.org::allbinary::data::generator::UniqueIdGenerator::setFile_2($stringBuffer.toString_0(), $!jf_IDFILE);
        self;
    }
}


JR.register('org::allbinary::data::generator::OrderItemIdGenerator', org::allbinary::data::generator::OrderItemIdGenerator);

