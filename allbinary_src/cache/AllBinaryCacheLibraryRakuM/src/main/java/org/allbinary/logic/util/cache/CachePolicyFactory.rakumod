# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache
use v6.d;
need JR;
need java::lang::Object;
my $jci_CachePolicyFactory;
my $jsf_CachePolicyFactory__instance = Any;

class org::allbinary::logic::util::cache::CachePolicyFactory is java::lang::Object {
    has $.jf_NAME is rw = Any;
    has $.jf_MAX_TIME_THOUSAND_MAX is rw = Any;
    has $.jf_THIRTY_MINUTES_TEN_THOUSAND_MAX is rw = Any;
    has $.jf_THIRTY_MINUTES_FIFTY_THOUSAND_MAX is rw = Any;
    has $.jf_ONE_MINUTE_FIVE_MAX is rw = Any;
    has $.jf_ONE_MINUTE_TEN_MAX is rw = Any;
    has $.jf_ONE_MINUTE_ONE_HUNDRED_MAX is rw = Any;

    submethod TWEAK() { $jci_CachePolicyFactory or org::allbinary::logic::util::cache::CachePolicyFactory.jclinit; }

    method jclinit() {
        return if $jci_CachePolicyFactory;
        $jci_CachePolicyFactory = True;
        $jsf_CachePolicyFactory__instance = JR.c('org::allbinary::logic::util::cache::CachePolicyFactory').new.jinit_CachePolicyFactory_0();
    }
    method jsget_instance() is rw { $jci_CachePolicyFactory or org::allbinary::logic::util::cache::CachePolicyFactory.jclinit; $jsf_CachePolicyFactory__instance }

    method initFields_CachePolicyFactory() {
        $!jf_NAME = 'lru';
        $!jf_MAX_TIME_THOUSAND_MAX = JR.c('org::allbinary::logic::util::cache::CachePolicy').new.jinit_CachePolicy_3($!jf_NAME, JR.c('java::lang::Long').jsget_MAX_VALUE, 1000);
        $!jf_THIRTY_MINUTES_TEN_THOUSAND_MAX = JR.c('org::allbinary::logic::util::cache::CachePolicy').new.jinit_CachePolicy_3($!jf_NAME, JR.i32(JR.i32(1000 * 60) * 30), 10000);
        $!jf_THIRTY_MINUTES_FIFTY_THOUSAND_MAX = JR.c('org::allbinary::logic::util::cache::CachePolicy').new.jinit_CachePolicy_3($!jf_NAME, JR.i32(JR.i32(1000 * 60) * 30), 100000);
        $!jf_ONE_MINUTE_FIVE_MAX = JR.c('org::allbinary::logic::util::cache::CachePolicy').new.jinit_CachePolicy_3($!jf_NAME, JR.i32(JR.i32(1000 * 60) * 1), 5);
        $!jf_ONE_MINUTE_TEN_MAX = JR.c('org::allbinary::logic::util::cache::CachePolicy').new.jinit_CachePolicy_3($!jf_NAME, JR.i32(JR.i32(1000 * 60) * 1), 10);
        $!jf_ONE_MINUTE_ONE_HUNDRED_MAX = JR.c('org::allbinary::logic::util::cache::CachePolicy').new.jinit_CachePolicy_3($!jf_NAME, JR.i32(JR.i32(1000 * 60) * 1), 100);
        self;
    }

    method jinit_CachePolicyFactory_0() {
        self.jinit_Object_0();
        self.initFields_CachePolicyFactory();
        self;
    }
    method getInstance_0() {
        $jci_CachePolicyFactory or org::allbinary::logic::util::cache::CachePolicyFactory.jclinit;
        return $jsf_CachePolicyFactory__instance;
    }
}


JR.register('org::allbinary::logic::util::cache::CachePolicyFactory', org::allbinary::logic::util::cache::CachePolicyFactory);

