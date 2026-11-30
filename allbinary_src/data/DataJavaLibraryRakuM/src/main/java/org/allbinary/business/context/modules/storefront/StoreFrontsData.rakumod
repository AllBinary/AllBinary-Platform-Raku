# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront
use v6.d;
need JR;
need java::lang::Object;
my $jci_StoreFrontsData;
my $jsf_StoreFrontsData__instance = Any;

class org::allbinary::business::context::modules::storefront::StoreFrontsData is java::lang::Object {
    has $.jf_TYPE is rw = Any;
    has $.jf_RETAIL is rw = Any;
    has $.jf_SUBSCRIPTION is rw = Any;
    has $.jf_AUCTION is rw = Any;
    has $.jf_NEWS is rw = Any;
    has $.jf_BLOG is rw = Any;
    has $.jf_FORUM is rw = Any;

    submethod TWEAK() { $jci_StoreFrontsData or org::allbinary::business::context::modules::storefront::StoreFrontsData.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontsData;
        $jci_StoreFrontsData = True;
        $jsf_StoreFrontsData__instance = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontsData').new.jinit_StoreFrontsData_0();
    }
    method jsget_instance() is rw { $jci_StoreFrontsData or org::allbinary::business::context::modules::storefront::StoreFrontsData.jclinit; $jsf_StoreFrontsData__instance }

    method initFields_StoreFrontsData() {
        $!jf_TYPE = 'STOREFRONTS_TYPE';
        $!jf_RETAIL = 'STOREFRONTS_RETAIL';
        $!jf_SUBSCRIPTION = 'STOREFRONTS_SUBSCRIPTION';
        $!jf_AUCTION = 'STOREFRONTS_AUCTION';
        $!jf_NEWS = 'STOREFRONTS_NEWS';
        $!jf_BLOG = 'STOREFRONTS_BLOG';
        $!jf_FORUM = 'STOREFRONTS_FORUM';
        self;
    }

    method jinit_StoreFrontsData_0() {
        self.jinit_Object_0();
        self.initFields_StoreFrontsData();
        self;
    }
    method getInstance_0() {
        $jci_StoreFrontsData or org::allbinary::business::context::modules::storefront::StoreFrontsData.jclinit;
        return $jsf_StoreFrontsData__instance;
    }
}


JR.register('org::allbinary::business::context::modules::storefront::StoreFrontsData', org::allbinary::business::context::modules::storefront::StoreFrontsData);

