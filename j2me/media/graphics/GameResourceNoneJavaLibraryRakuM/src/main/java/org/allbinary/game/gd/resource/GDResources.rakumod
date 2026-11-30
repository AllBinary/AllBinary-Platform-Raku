# Generated Code Do Not Modify
# package org.allbinary.game.gd.resource
use v6.d;
need JR;
need java::lang::Object;
my $jci_GDResources;
my $jsf_GDResources__instance = Any;

class org::allbinary::game::gd::resource::GDResources is java::lang::Object {
    has $.jf_resourceStringArray is rw = Any;
    has $.jf_currentLayoutRequiredTotal is rw = 0;

    submethod TWEAK() { $jci_GDResources or org::allbinary::game::gd::resource::GDResources.jclinit; }

    method jclinit() {
        return if $jci_GDResources;
        $jci_GDResources = True;
        $jsf_GDResources__instance = JR.c('org::allbinary::game::gd::resource::GDResources').new.jinit_GDResources_0();
    }
    method jsget_instance() is rw { $jci_GDResources or org::allbinary::game::gd::resource::GDResources.jclinit; $jsf_GDResources__instance }

    method initFields_GDResources() {
        $!jf_resourceStringArray = [];
        self;
    }

    method jinit_GDResources_0() {
        self.jinit_Object_0();
        self.initFields_GDResources();
        self;
    }
    method getInstance_0() {
        $jci_GDResources or org::allbinary::game::gd::resource::GDResources.jclinit;
        return $jsf_GDResources__instance;
    }
}


JR.register('org::allbinary::game::gd::resource::GDResources', org::allbinary::game::gd::resource::GDResources);

