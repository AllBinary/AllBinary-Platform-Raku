# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
use v6.d;
need JR;
need java::lang::Object;
my $jci_URIResolverStrings;
my $jsf_URIResolverStrings__instance = Any;

class org::allbinary::data::tree::dom::URIResolverStrings is java::lang::Object {
    has $.jf_IMPORT_URL is rw = Any;
    has $.jf_ATTEMPT is rw = Any;
    has $.jf_BASE is rw = Any;
    has $.jf_NEW_PATH is rw = Any;
    has $.jf_NOTE is rw = Any;
    has $.jf_URL_GLOBAL is rw = Any;
    has $.jf_REQUIRED_EXTENSION is rw = Any;
    has $.jf_RESOLVE is rw = Any;

    submethod TWEAK() { $jci_URIResolverStrings or org::allbinary::data::tree::dom::URIResolverStrings.jclinit; }

    method jclinit() {
        return if $jci_URIResolverStrings;
        $jci_URIResolverStrings = True;
        $jsf_URIResolverStrings__instance = JR.c('org::allbinary::data::tree::dom::URIResolverStrings').new.jinit_URIResolverStrings_0();
    }
    method jsget_instance() is rw { $jci_URIResolverStrings or org::allbinary::data::tree::dom::URIResolverStrings.jclinit; $jsf_URIResolverStrings__instance }

    method initFields_URIResolverStrings() {
        $!jf_IMPORT_URL = '/{import url}';
        $!jf_ATTEMPT = 'attempt to use xsl:import: href=';
        $!jf_BASE = "\nBase= ";
        $!jf_NEW_PATH = "\nNew path= ";
        $!jf_NOTE = "\nNote: ";
        $!jf_URL_GLOBAL = ' is a urlglobal';
        $!jf_REQUIRED_EXTENSION = "\nRequired Extension: ";
        $!jf_RESOLVE = 'resolve';
        self;
    }

    method jinit_URIResolverStrings_0() {
        self.jinit_Object_0();
        self.initFields_URIResolverStrings();
        self;
    }
    method getInstance_0() {
        $jci_URIResolverStrings or org::allbinary::data::tree::dom::URIResolverStrings.jclinit;
        return $jsf_URIResolverStrings__instance;
    }
}


JR.register('org::allbinary::data::tree::dom::URIResolverStrings', org::allbinary::data::tree::dom::URIResolverStrings);

