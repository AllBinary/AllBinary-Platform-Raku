# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.osgi
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::osgi::OSGIServiceVisitorInterface;
my $jci_InputAutomationModuleOSGIServiceVisitor;

class org::allbinary::input::automation::module::osgi::InputAutomationModuleOSGIServiceVisitor is java::lang::Object does org::allbinary::osgi::OSGIServiceVisitorInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_InputAutomationModuleOSGIServiceVisitor or org::allbinary::input::automation::module::osgi::InputAutomationModuleOSGIServiceVisitor.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationModuleOSGIServiceVisitor;
        $jci_InputAutomationModuleOSGIServiceVisitor = True;
    }

    method initFields_InputAutomationModuleOSGIServiceVisitor() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_InputAutomationModuleOSGIServiceVisitor_0() {
        self.jinit_Object_0();
        self.initFields_InputAutomationModuleOSGIServiceVisitor();
        self;
    }
    multi method visit_1($anyType is copy) {
        return self.visit_1($anyType);
    }
    multi method visit_1($osgiServiceInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::osgi::OSGIServiceInterface')) }) {
        {
            my $inputAutomationModuleService = $osgiServiceInterface;
            my $inputAutomationModuleInterfaceArray = $inputAutomationModuleService.getInputAutomationModuleInterfaceArray_0();
            {
                my $index = 0;
                loop (; ($index < $inputAutomationModuleInterfaceArray.elems); JR.inc('INT', $index, 1)) {
                JR.c('org::allbinary::input::automation::InputAutomationJFrame').getInstance_0().onAdd_1(JR.c('org::allbinary::input::automation::configuration::InputAutomationConfigurationUtil').getChangeEvent_1($inputAutomationModuleInterfaceArray[$index]));
            }
            }
            return True;
            CATCH { default {
                my $jcaughtN68711 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68711, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68711;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'visit', $e);
            return False;
                } else {
                    JR.throw($jcaughtN68711);
                }
            } }
        }
    }
}


JR.register('org::allbinary::input::automation::module::osgi::InputAutomationModuleOSGIServiceVisitor', org::allbinary::input::automation::module::osgi::InputAutomationModuleOSGIServiceVisitor);

