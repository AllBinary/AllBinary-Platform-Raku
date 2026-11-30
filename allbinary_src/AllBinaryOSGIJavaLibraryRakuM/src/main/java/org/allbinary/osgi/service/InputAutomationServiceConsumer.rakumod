# Generated Code Do Not Modify
# package org.allbinary.osgi.service
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputAutomationServiceConsumer;

class org::allbinary::osgi::service::InputAutomationServiceConsumer is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_osgiServiceUtil is rw = Any;
    has $.jf_registryName is rw = Any;
    has $.jf_bundleContext is rw = Any;
    has $.jf_osgiServiceVisitorInterface is rw = Any;

    submethod TWEAK() { $jci_InputAutomationServiceConsumer or org::allbinary::osgi::service::InputAutomationServiceConsumer.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationServiceConsumer;
        $jci_InputAutomationServiceConsumer = True;
    }

    method initFields_InputAutomationServiceConsumer() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_osgiServiceUtil = JR.c('org::allbinary::osgi::service::OSGIServiceUtil').getInstance_0();
        self;
    }
    method jinit_InputAutomationServiceConsumer_3($registryName is copy, $bundleContext is copy, $osgiServiceVisitorInterface is copy) {
        self.jinit_Object_0();
        self.initFields_InputAutomationServiceConsumer();
        self.setRegistryName_1($registryName);
        self.setBundleContext_1($bundleContext);
        self.setOsgiServiceVisitorInterface_1($osgiServiceVisitorInterface);
        self;
    }
    method process_0() {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_PROCESS);
        my $vector = $!jf_osgiServiceUtil.getServicesObjectVector_2(self.getBundleContext_0(), self.getServiceReferences_0());
        $!jf_logUtil.putF_3((JR.s((JR.s('Processing ') ~ JR.str($vector.size_0()))) ~ JR.s(' Services')), self, $!jf_commonStrings.jf_PROCESS);
        my $size = $vector.size_0();
        my $osgiServiceInterface = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $osgiServiceInterface = $vector.get_1($index);
            if ((!self.getOsgiServiceVisitorInterface_0().visit_1($osgiServiceInterface))) {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('Unable to process service: ') ~ JR.str($osgiServiceInterface))));
            }
        }
        }
    }
    method getServiceReferences_0() {
        return self.getBundleContext_0().getServiceReferences_2(self.getRegistryName_0(), Any);
    }
    method getBundleContext_0() {
        return $!jf_bundleContext;
    }
    method setBundleContext_1($aBundleContext is copy) {
        $!jf_bundleContext = $aBundleContext;
    }
    method getRegistryName_0() {
        return $!jf_registryName;
    }
    method setRegistryName_1($registryName is copy) {
        $!jf_registryName = $registryName;
    }
    method getOsgiServiceVisitorInterface_0() {
        return $!jf_osgiServiceVisitorInterface;
    }
    method setOsgiServiceVisitorInterface_1($osgiServiceVisitorInterface is copy) {
        $!jf_osgiServiceVisitorInterface = $osgiServiceVisitorInterface;
    }
}


JR.register('org::allbinary::osgi::service::InputAutomationServiceConsumer', org::allbinary::osgi::service::InputAutomationServiceConsumer);

