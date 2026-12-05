# Generated Code Do Not Modify
# package org.allbinary.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::thread::ARunnable;
my $jci_ImageTool;
my $jci_ImageTool_ImageTool_Anon_main_1;

class org::allbinary::image::ImageTool is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_ImageTool or org::allbinary::image::ImageTool.jclinit; }

    method jclinit() {
        return if $jci_ImageTool;
        $jci_ImageTool = True;
    }

    method initFields_ImageTool() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_ImageTool_0() {
        self.jinit_Object_0();
        self.initFields_ImageTool();
        self;
    }
    method main_1($args is copy) {
        $jci_ImageTool or org::allbinary::image::ImageTool.jclinit;
        JR.c('java::awt::EventQueue').invokeLater_1(JR.c('org::allbinary::image::ImageTool_ImageTool_Anon_main_1').new.jinit_ImageTool_ImageTool_Anon_main_1_0());
    }
}

class org::allbinary::image::ImageTool_ImageTool_Anon_main_1 is org::allbinary::thread::ARunnable {

    submethod TWEAK() { $jci_ImageTool_ImageTool_Anon_main_1 or org::allbinary::image::ImageTool_ImageTool_Anon_main_1.jclinit; }

    method jclinit() {
        return if $jci_ImageTool_ImageTool_Anon_main_1;
        $jci_ImageTool_ImageTool_Anon_main_1 = True;
        org::allbinary::thread::ARunnable.jclinit;
    }

    method initFields_ImageTool_ImageTool_Anon_main_1() {
        self;
    }
        method jinit_ImageTool_ImageTool_Anon_main_1_0() {
            self.jinit_ARunnable_0();
            self.initFields_ImageTool_ImageTool_Anon_main_1();
            self;
        }
        method run_0() {
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            {
                $logUtil.putF_3($commonStrings.jf_START, self, $commonStrings.jf_RUN);
                JR.c('org::allbinary::image::gui::ImageToolJFrame').new.jinit_ImageToolJFrame_0().setVisible_1(True);
                CATCH { default {
                    my $jcaughtN68195 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN68195, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN68195;
                $logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_RUN, $e);
                    } else {
                        JR.throw($jcaughtN68195);
                    }
                } }
            }
        }
}


JR.register('org::allbinary::image::ImageTool', org::allbinary::image::ImageTool);
JR.register('org::allbinary::image::ImageTool_ImageTool_Anon_main_1', org::allbinary::image::ImageTool_ImageTool_Anon_main_1);

