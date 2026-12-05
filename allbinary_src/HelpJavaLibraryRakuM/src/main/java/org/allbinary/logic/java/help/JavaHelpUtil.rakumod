# Generated Code Do Not Modify
# package org.allbinary.logic.java.help
use v6.d;
need JR;
need java::lang::Object;
my $jci_JavaHelpUtil;
my $jsf_JavaHelpUtil__instance = Any;

class org::allbinary::logic::java::help::JavaHelpUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_point is rw = Any;
    has $.jf_dimension is rw = Any;
    has $.jf_contextSensitiveHelpActionEvent is rw = Any;
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_JavaHelpUtil or org::allbinary::logic::java::help::JavaHelpUtil.jclinit; }

    method jclinit() {
        return if $jci_JavaHelpUtil;
        $jci_JavaHelpUtil = True;
        $jsf_JavaHelpUtil__instance = JR.c('org::allbinary::logic::java::help::JavaHelpUtil').new.jinit_JavaHelpUtil_0();
    }
    method jsget_instance() is rw { $jci_JavaHelpUtil or org::allbinary::logic::java::help::JavaHelpUtil.jclinit; $jsf_JavaHelpUtil__instance }

    method initFields_JavaHelpUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_point = JR.c('org::allbinary::logic::java::help::Point').new.jinit_Point_2(0, 0);
        $!jf_dimension = JR.c('org::allbinary::logic::java::help::Dimension').new.jinit_Dimension_2(640, 480);
        $!jf_contextSensitiveHelpActionEvent = JR.c('java::awt::event::ActionEvent').new.jinit_ActionEvent_3(JR.c('org::allbinary::logic::java::help::JLabel').new.jinit_JLabel_0(), JR.c('java::awt::event::ActionEvent').jsget_ACTION_FIRST, Any);
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_JavaHelpUtil or org::allbinary::logic::java::help::JavaHelpUtil.jclinit;
        return $jsf_JavaHelpUtil__instance;
    }
    method jinit_JavaHelpUtil_0() {
        self.jinit_Object_0();
        self.initFields_JavaHelpUtil();
        self;
    }
    multi method getHelpSet_1($filePath is copy where { !.defined || $_ ~~ Str }) {
        {
            my $helpSetURI = JR.c('java::io::File').new.jinit_File_1($filePath).toURI_0();
            my $helpSetURL = $helpSetURI.toURL_0();
            return self.getHelpSet_1($helpSetURL);
            CATCH { default {
                my $jcaughtN69021 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69021, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69021;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self.getInstance_0(), 'set', $e);
            return Any;
                } else {
                    JR.throw($jcaughtN69021);
                }
            } }
        }
    }
    multi method getHelpSet_1($url is copy where { !.defined || JR.instanceOf($_, JR.c('java::net::URL')) }) {
        {
            return JR.c('javax::help::HelpSet').new.jinit_HelpSet_2(Any, $url);
            CATCH { default {
                my $jcaughtN69312 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69312, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69312;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self.getInstance_0(), 'set', $e);
            return Any;
                } else {
                    JR.throw($jcaughtN69312);
                }
            } }
        }
    }
    method show_1($helpSet is copy) {
        {
            my $helpBroker = $helpSet.createHelpBroker_0();
            $helpBroker.setLocation_1($!jf_point);
            $helpBroker.setSize_1($!jf_dimension);
            JR.c('org::allbinary::logic::java::help::CSH_DisplayHelpFromSource').new.jinit_CSH_DisplayHelpFromSource_1($helpBroker).actionPerformed_1($!jf_contextSensitiveHelpActionEvent);
            $!jf_logUtil.putF_3('CSH Action', self.getInstance_0(), 'show');
            CATCH { default {
                my $jcaughtN69506 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69506, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69506;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self.getInstance_0(), 'show', $e);
                } else {
                    JR.throw($jcaughtN69506);
                }
            } }
        }
    }
    method main_1($args is copy) {
        $jci_JavaHelpUtil or org::allbinary::logic::java::help::JavaHelpUtil.jclinit;
        {
            my $javaHelpUtil = JR.c('org::allbinary::logic::java::help::JavaHelpUtil').getInstance_0();
            $javaHelpUtil.show_1($javaHelpUtil.getHelpSet_1('G:/mnt/bc/mydev/working/automation/InputAutomationJavaApplication/AllBinaryInputAutomationHelp/AllBinaryInputAutomation.hs'));
            CATCH { default {
                my $jcaughtN69860 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69860, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69860;
                } else {
                    JR.throw($jcaughtN69860);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::java::help::JavaHelpUtil', org::allbinary::logic::java::help::JavaHelpUtil);

