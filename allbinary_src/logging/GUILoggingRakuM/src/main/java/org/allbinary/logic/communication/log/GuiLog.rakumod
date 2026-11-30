# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
use v6.d;
need JR;
need java::lang::Object;
my $jci_GuiLog;
my $jsf_GuiLog__instance = Any;

class org::allbinary::logic::communication::log::GuiLog is java::lang::Object {
    has $.jf_logFormatUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_GuiLog or org::allbinary::logic::communication::log::GuiLog.jclinit; }

    method jclinit() {
        return if $jci_GuiLog;
        $jci_GuiLog = True;
        $jsf_GuiLog__instance = JR.c('org::allbinary::logic::communication::log::GuiLog').new.jinit_GuiLog_0();
    }
    method jsget_instance() is rw { $jci_GuiLog or org::allbinary::logic::communication::log::GuiLog.jclinit; $jsf_GuiLog__instance }

    method initFields_GuiLog() {
        $!jf_logFormatUtil = JR.c('org::allbinary::logic::communication::log::LogFormatUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_GuiLog or org::allbinary::logic::communication::log::GuiLog.jclinit;
        return $jsf_GuiLog__instance;
    }
    method jinit_GuiLog_0() {
        self.jinit_Object_0();
        self.initFields_GuiLog();
        self;
    }
    method showDialog_1($msg is copy) {
        my $error = JR.c('org::allbinary::logic::communication::log::JDialog').new.jinit_JDialog_0();
        my $size = JR.i32($msg.length_0() * 9);
        my $x = $size;
        if (($x > 550)) {
            $x = 550;
        }
        $error.getContentPane_0().setLayout_1(JR.c('org::allbinary::logic::communication::log::GridLayout').new.jinit_GridLayout_2(1, 1));
        if (($size > 255)) {
            my $y = 550;
            $error.setSize_2($x, $y);
            $error.getContentPane_0().add_1(JR.c('javax::swing::JScrollPane').new.jinit_JScrollPane_1(JR.c('javax::swing::JTextArea').new.jinit_JTextArea_1($msg)));
        } elsif (($size > 0)) {
            my $y = 50;
            $error.setSize_2($x, $y);
            $error.getContentPane_0().add_1(JR.c('javax::swing::JScrollPane').new.jinit_JScrollPane_1(JR.c('javax::swing::JLabel').new.jinit_JLabel_1($msg)));
        }
        $error.show_0();
    }
    multi method put_3($specialMessage is copy where { !.defined || $_ ~~ Str }, $anyType is copy, $functionName is copy where { !.defined || $_ ~~ Str }) {
        return self.put_4($specialMessage, $anyType, $functionName, Any);
    }
    multi method put_4($specialMessage is copy where { !.defined || $_ ~~ Str }, $anyType is copy, $functionName is copy where { !.defined || $_ ~~ Str }, $exception is copy where { !.defined || JR.instanceOf($_, JR.c('java::lang::Exception')) }) {
        {
            my $data = $!jf_logFormatUtil.get_4($specialMessage, JR.getClass($anyType).getName_0(), $functionName, $exception);
            self.showDialog_1($data);
            JR.c('java::lang::System').jsget_out.println_1($data);
            return $data;
            CATCH { default {
                my $jcaughtN68882 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68882, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68882;
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4($!jf_commonStrings.jf_EXCEPTION, self, 'put', $e);
            return 'Logging Error';
                } else {
                    JR.throw($jcaughtN68882);
                }
            } }
        }
    }
    multi method put_3($specialMessage is copy where { !.defined || $_ ~~ Str }, $className is copy where { !.defined || $_ ~~ Str }, $functionName is copy where { !.defined || $_ ~~ Str }) {
        return self.put_4($specialMessage, $className, $functionName, Any);
    }
    multi method put_4($specialMessage is copy where { !.defined || $_ ~~ Str }, $className is copy where { !.defined || $_ ~~ Str }, $functionName is copy where { !.defined || $_ ~~ Str }, $exception is copy where { !.defined || JR.instanceOf($_, JR.c('java::lang::Exception')) }) {
        {
            my $data = $!jf_logFormatUtil.get_4($specialMessage, $className, $functionName, $exception);
            self.showDialog_1($data);
            JR.c('java::lang::System').jsget_out.println_1($data);
            return $data;
            CATCH { default {
                my $jcaughtN69401 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69401, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69401;
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4($!jf_commonStrings.jf_EXCEPTION, self, 'put', $e);
            return 'Logging Error';
                } else {
                    JR.throw($jcaughtN69401);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::communication::log::GuiLog', org::allbinary::logic::communication::log::GuiLog);

