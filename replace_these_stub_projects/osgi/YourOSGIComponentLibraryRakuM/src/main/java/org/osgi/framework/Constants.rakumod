# Generated Code Do Not Modify
# package org.osgi.framework
use v6.d;
need JR;
need java::lang::Object;
my $jci_Constants;
my $jsf_Constants__BUNDLE_SYMBOLICNAME = Any;

role org::osgi::framework::Constants {
}

class org::osgi::framework::Constants_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_Constants;
        $jci_Constants = True;
        $jsf_Constants__BUNDLE_SYMBOLICNAME = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
    method jsget_BUNDLE_SYMBOLICNAME() is rw { $jci_Constants or org::osgi::framework::Constants_jstatics.jclinit; $jsf_Constants__BUNDLE_SYMBOLICNAME }
}


JR.register('org::osgi::framework::Constants', org::osgi::framework::Constants);
JR.register('org::osgi::framework::Constants_jstatics', org::osgi::framework::Constants_jstatics);

