# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.screen
use v6.d;
need JR;
need java::lang::Object;
need javax::microedition::lcdui::Form;
need org::allbinary::graphics::displayable::command::MyCommandInterface;
need org::allbinary::game::displayable::canvas::MenuListener;
my $jci_CommandForm;
my $jsf_CommandForm__NULL_COMMAND_FORM = Any;

class org::allbinary::graphics::displayable::screen::CommandForm is javax::microedition::lcdui::Form does org::allbinary::graphics::displayable::command::MyCommandInterface does org::allbinary::game::displayable::canvas::MenuListener {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_repaintProcessor is rw = Any;
    has $.jf_commandStack is rw = Any;

    submethod TWEAK() { $jci_CommandForm or org::allbinary::graphics::displayable::screen::CommandForm.jclinit; }

    method jclinit() {
        return if $jci_CommandForm;
        $jci_CommandForm = True;
        javax::microedition::lcdui::Form.jclinit;
        $jsf_CommandForm__NULL_COMMAND_FORM = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_NULL_COMMAND_FORM() is rw { $jci_CommandForm or org::allbinary::graphics::displayable::screen::CommandForm.jclinit; $jsf_CommandForm__NULL_COMMAND_FORM }

    method initFields_CommandForm() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_repaintProcessor = JR.c('org::allbinary::graphics::displayable::screen::ScreenRepaintProcessorFactory').getInstance_0().create_1(self);
        self;
    }
    method getNullCommandForm_0() {
        $jci_CommandForm or org::allbinary::graphics::displayable::screen::CommandForm.jclinit;
        if ((JR.same($jsf_CommandForm__NULL_COMMAND_FORM, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_CommandForm__NULL_COMMAND_FORM = JR.c('org::allbinary::graphics::displayable::screen::CommandForm').new.jinit_CommandForm_4(JR.c('javax::microedition::lcdui::NullCommandListener').jsget_NULL_COMMAND_LISTENER, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_BLACK, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE);
        }
        return $jsf_CommandForm__NULL_COMMAND_FORM;
    }
    method jinit_CommandForm_4($commandListener is copy, $formTitle is copy, $backgrounBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_Form_1($formTitle);
        self.initFields_CommandForm();
        $!jf_commandStack = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createStack_0();
        {
            $!jf_repaintProcessor.process_0();
            CATCH { default {
                my $jcaughtN77151 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77151, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77151;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_CONSTRUCTOR, $e);
                } else {
                    JR.throw($jcaughtN77151);
                }
            } }
        }
        self;
    }
    method initCommands_1($cmdListener is copy) {
    }
    method open_0() {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'open');
    }
    method close_0() {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_CLOSE);
    }
    method update_0() {
        $!jf_repaintProcessor.process_0();
    }
    method getSourceId_0() {
        return 0;
    }
    method addCommand_1($command is copy) {
        $!jf_commandStack.push_1($command);
        self.javax::microedition::lcdui::Form::addCommand_1($command);
    }
    method removeAllCommands_0() {
        my $size = $!jf_commandStack.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            self.javax::microedition::lcdui::Form::removeCommand_1($!jf_commandStack.pop_0());
        }
        }
    }
}


JR.register('org::allbinary::graphics::displayable::screen::CommandForm', org::allbinary::graphics::displayable::screen::CommandForm);

