# Generated Code Do Not Modify
# package org.allbinary.osgi.service
use v6.d;
need JR;
need java::lang::Object;
my $jci_OSGIServiceUtil;
my $jsf_OSGIServiceUtil__instance = Any;

class org::allbinary::osgi::service::OSGIServiceUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_OSGIServiceUtil or org::allbinary::osgi::service::OSGIServiceUtil.jclinit; }

    method jclinit() {
        return if $jci_OSGIServiceUtil;
        $jci_OSGIServiceUtil = True;
        $jsf_OSGIServiceUtil__instance = JR.c('org::allbinary::osgi::service::OSGIServiceUtil').new.jinit_OSGIServiceUtil_0();
    }
    method jsget_instance() is rw { $jci_OSGIServiceUtil or org::allbinary::osgi::service::OSGIServiceUtil.jclinit; $jsf_OSGIServiceUtil__instance }

    method initFields_OSGIServiceUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_OSGIServiceUtil or org::allbinary::osgi::service::OSGIServiceUtil.jclinit;
        return $jsf_OSGIServiceUtil__instance;
    }
    method jinit_OSGIServiceUtil_0() {
        self.jinit_Object_0();
        self.initFields_OSGIServiceUtil();
        self;
    }
    method getServicesObjectVector_2($bundleContext is copy, $serviceReferences is copy) {
        my $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        if ((($serviceReferences).defined)) {
            my $size = $serviceReferences.elems;
            $!jf_logUtil.putF_3((JR.s('Service References: ') ~ JR.str($size)), self, 'getServicesObjectVector');
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $serviceReference = $serviceReferences[$index];
                if ((($serviceReference).defined)) {
                    my $osgiServiceInterface = $bundleContext.getService_1($serviceReference);
                    if ((!($osgiServiceInterface).defined)) {
                        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Service For Reference'));
                    }
                    $vector.add_1($osgiServiceInterface);
                }
            }
            }
        }
        return $vector;
    }
}


JR.register('org::allbinary::osgi::service::OSGIServiceUtil', org::allbinary::osgi::service::OSGIServiceUtil);

