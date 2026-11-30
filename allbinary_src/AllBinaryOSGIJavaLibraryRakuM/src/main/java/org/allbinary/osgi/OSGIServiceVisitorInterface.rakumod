# Generated Code Do Not Modify
# package org.allbinary.osgi
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::visitor::VisitorInterface;
my $jci_OSGIServiceVisitorInterface;

role org::allbinary::osgi::OSGIServiceVisitorInterface does org::allbinary::logic::util::visitor::VisitorInterface {
}

class org::allbinary::osgi::OSGIServiceVisitorInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_OSGIServiceVisitorInterface;
        $jci_OSGIServiceVisitorInterface = True;
    }
    
}


JR.register('org::allbinary::osgi::OSGIServiceVisitorInterface', org::allbinary::osgi::OSGIServiceVisitorInterface);
JR.register('org::allbinary::osgi::OSGIServiceVisitorInterface_jstatics', org::allbinary::osgi::OSGIServiceVisitorInterface_jstatics);
#jdeclare: visit_1

