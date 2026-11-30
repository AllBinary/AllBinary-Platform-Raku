# Generated Code Do Not Modify
# package org.allbinary.input.automation.robot.osgi
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::osgi::OSGIServiceVisitorInterface;
my $jci_InputAutomationRobotOSGIServiceVisitor;

class org::allbinary::input::automation::robot::osgi::InputAutomationRobotOSGIServiceVisitor is java::lang::Object does org::allbinary::osgi::OSGIServiceVisitorInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_InputAutomationRobotOSGIServiceVisitor or org::allbinary::input::automation::robot::osgi::InputAutomationRobotOSGIServiceVisitor.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationRobotOSGIServiceVisitor;
        $jci_InputAutomationRobotOSGIServiceVisitor = True;
    }

    method initFields_InputAutomationRobotOSGIServiceVisitor() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_InputAutomationRobotOSGIServiceVisitor_0() {
        self.jinit_Object_0();
        self.initFields_InputAutomationRobotOSGIServiceVisitor();
        self;
    }
    multi method visit_1($anyType is copy) {
        return self.visit_1($anyType);
    }
    multi method visit_1($osgiServiceInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::osgi::OSGIServiceInterface')) }) {
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'visit');
            my $inputAutomationRobotServiceInterface = $osgiServiceInterface;
            my $inputRobotInterfaceArray = $inputAutomationRobotServiceInterface.getInputRobotInterfaceArray_0();
            {
                my $index = 0;
                loop (; ($index < $inputRobotInterfaceArray.elems); JR.inc('INT', $index, 1)) {
                $!jf_logUtil.putF_3((JR.s('Adding: ') ~ JR.s($inputRobotInterfaceArray[$index].getName_0())), self, 'visit');
                JR.c('org::allbinary::input::automation::robot::InputRobotFactory').getInstance_0().add_1($inputRobotInterfaceArray[$index]);
            }
            }
            return True;
            CATCH { default {
                my $jcaughtN68786 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68786, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68786;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'visit', $e);
            return False;
                } else {
                    JR.throw($jcaughtN68786);
                }
            } }
        }
    }
}


JR.register('org::allbinary::input::automation::robot::osgi::InputAutomationRobotOSGIServiceVisitor', org::allbinary::input::automation::robot::osgi::InputAutomationRobotOSGIServiceVisitor);

