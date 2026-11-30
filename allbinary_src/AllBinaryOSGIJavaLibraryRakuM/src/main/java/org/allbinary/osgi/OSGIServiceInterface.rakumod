# Generated Code Do Not Modify
# package org.allbinary.osgi
use v6.d;
need JR;
need java::lang::Object;
my $jci_OSGIServiceInterface;

role org::allbinary::osgi::OSGIServiceInterface {
}

class org::allbinary::osgi::OSGIServiceInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_OSGIServiceInterface;
        $jci_OSGIServiceInterface = True;
    }
}


JR.register('org::allbinary::osgi::OSGIServiceInterface', org::allbinary::osgi::OSGIServiceInterface);
JR.register('org::allbinary::osgi::OSGIServiceInterface_jstatics', org::allbinary::osgi::OSGIServiceInterface_jstatics);

