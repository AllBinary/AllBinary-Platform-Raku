# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache
use v6.d;
need JR;
need java::lang::Object;
my $jci_CacheType;

class org::allbinary::logic::util::cache::CacheType is java::lang::Object {
    has $.jf_vendor is rw = Any;
    has $.jf_type is rw = Any;

    submethod TWEAK() { $jci_CacheType or org::allbinary::logic::util::cache::CacheType.jclinit; }

    method jclinit() {
        return if $jci_CacheType;
        $jci_CacheType = True;
    }

    method initFields_CacheType() {
        self;
    }
    method jinit_CacheType_2($vendor is copy, $type is copy) {
        self.jinit_Object_0();
        self.initFields_CacheType();
        $!jf_vendor = $vendor;
        $!jf_type = $type;
        self;
    }
    method getVendor_0() {
        return $!jf_vendor;
    }
    method getType_0() {
        return $!jf_type;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('CacheType: Vendor: ');
        $stringBuffer.append_1(self.getVendor_0());
        $stringBuffer.append_1(' Type: ');
        $stringBuffer.append_1(self.getType_0());
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::logic::util::cache::CacheType', org::allbinary::logic::util::cache::CacheType);

