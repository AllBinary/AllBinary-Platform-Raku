# Generated Code Do Not Modify
# package org.allbinary.game.gd.resource
use v6.d;
need JR;
need java::lang::Object;
my $jci_GDLazyResources;
my $jsf_GDLazyResources__instance = Any;

class org::allbinary::game::gd::resource::GDLazyResources is java::lang::Object {
    has $.jf_imageResourceWidthArray is rw = Any;
    has $.jf_imageResourceHeightArray is rw = Any;
    has $.jf_requiredResourcesBeforeLoadingArray is rw = Any;

    submethod TWEAK() { $jci_GDLazyResources or org::allbinary::game::gd::resource::GDLazyResources.jclinit; }

    method jclinit() {
        return if $jci_GDLazyResources;
        $jci_GDLazyResources = True;
        $jsf_GDLazyResources__instance = JR.c('org::allbinary::game::gd::resource::GDLazyResources').new.jinit_GDLazyResources_0();
    }
    method jsget_instance() is rw { $jci_GDLazyResources or org::allbinary::game::gd::resource::GDLazyResources.jclinit; $jsf_GDLazyResources__instance }

    method initFields_GDLazyResources() {
        $!jf_imageResourceWidthArray = [];
        $!jf_imageResourceHeightArray = [];
        $!jf_requiredResourcesBeforeLoadingArray = [];
        self;
    }

    method jinit_GDLazyResources_0() {
        self.jinit_Object_0();
        self.initFields_GDLazyResources();
        self;
    }
    method getInstance_0() {
        $jci_GDLazyResources or org::allbinary::game::gd::resource::GDLazyResources.jclinit;
        return $jsf_GDLazyResources__instance;
    }
}


JR.register('org::allbinary::game::gd::resource::GDLazyResources', org::allbinary::game::gd::resource::GDLazyResources);

