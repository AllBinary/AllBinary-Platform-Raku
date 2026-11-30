# Generated Code Do Not Modify
# package org.allbinary.osgi
use v6.d;
need JR;
need java::lang::Object;
my $jci_OSGIActivatorUtil;

class org::allbinary::osgi::OSGIActivatorUtil is java::lang::Object {

    submethod TWEAK() { $jci_OSGIActivatorUtil or org::allbinary::osgi::OSGIActivatorUtil.jclinit; }

    method jclinit() {
        return if $jci_OSGIActivatorUtil;
        $jci_OSGIActivatorUtil = True;
    }

    method initFields_OSGIActivatorUtil() {
        self;
    }
    method jinit_OSGIActivatorUtil_0() {
        self.jinit_Object_0();
        self.initFields_OSGIActivatorUtil();
        self;
    }
    method registerAsService_3($bundleContext is copy, $anyType is copy, $serviceName is copy) {
        $jci_OSGIActivatorUtil or org::allbinary::osgi::OSGIActivatorUtil.jclinit;
        JR.c('org::allbinary::osgi::OSGIActivatorUtil').registerAsService_4($bundleContext, $anyType, $serviceName, JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0());
    }
    method registerAsService_4($bundleContext is copy, $anyType is copy, $serviceName is copy, $properties is copy) {
        $jci_OSGIActivatorUtil or org::allbinary::osgi::OSGIActivatorUtil.jclinit;
        my $serviceRegistration = $bundleContext.registerService_3($serviceName, $anyType, $properties);
        my $serviceReference = $serviceRegistration.getReference_0();
        $serviceReference = $bundleContext.getServiceReference_1($serviceName);
        if ((JR.same($serviceReference, JR.c('org::osgi::framework::NullServiceReferenceFactory').getInstance_0().jf_NULL_SERVICE_REFERENCE))) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Such Service Reference'));
        }
    }
}


JR.register('org::allbinary::osgi::OSGIActivatorUtil', org::allbinary::osgi::OSGIActivatorUtil);

