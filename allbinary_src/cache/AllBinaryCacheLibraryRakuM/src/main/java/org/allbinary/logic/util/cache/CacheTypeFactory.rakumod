# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache
use v6.d;
need JR;
need java::lang::Object;
my $jci_CacheTypeFactory;
my $jsf_CacheTypeFactory__instance = Any;

class org::allbinary::logic::util::cache::CacheTypeFactory is java::lang::Object {
    has $.jf_NO_CACHE is rw = Any;
    has $.jf_CACHE is rw = Any;
    has $.jf_SET is rw = Any;
    has $.jf_CACHE_VECTOR is rw = Any;

    submethod TWEAK() { $jci_CacheTypeFactory or org::allbinary::logic::util::cache::CacheTypeFactory.jclinit; }

    method jclinit() {
        return if $jci_CacheTypeFactory;
        $jci_CacheTypeFactory = True;
        $jsf_CacheTypeFactory__instance = JR.c('org::allbinary::logic::util::cache::CacheTypeFactory').new.jinit_CacheTypeFactory_0();
    }
    method jsget_instance() is rw { $jci_CacheTypeFactory or org::allbinary::logic::util::cache::CacheTypeFactory.jclinit; $jsf_CacheTypeFactory__instance }

    method initFields_CacheTypeFactory() {
        $!jf_NO_CACHE = JR.c('org::allbinary::logic::util::cache::CacheType').new.jinit_CacheType_2(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        $!jf_CACHE = JR.c('org::allbinary::logic::util::cache::CacheType').new.jinit_CacheType_2(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        $!jf_SET = JR.c('org::allbinary::logic::util::cache::CacheType').new.jinit_CacheType_2(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, 'Set');
        $!jf_CACHE_VECTOR = JR.c('org::allbinary::logic::util::cache::CacheType').new.jinit_CacheType_2(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        self;
    }

    method jinit_CacheTypeFactory_0() {
        self.jinit_Object_0();
        self.initFields_CacheTypeFactory();
        self;
    }
    method getInstance_0() {
        $jci_CacheTypeFactory or org::allbinary::logic::util::cache::CacheTypeFactory.jclinit;
        return $jsf_CacheTypeFactory__instance;
    }
}


JR.register('org::allbinary::logic::util::cache::CacheTypeFactory', org::allbinary::logic::util::cache::CacheTypeFactory);

