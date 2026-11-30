# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools
use v6.d;
need JR;
need java::lang::Object;
my $jci_ToolFactory;
my $jsf_ToolFactory__instance = Any;

class org::allbinary::graphics::j2me::workarea::tools::ToolFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_selectedTool is rw = Any;
    has $.jf_tool is rw = Any;
    has $.jf_SELECTED_LABEL is rw = Any;

    submethod TWEAK() { $jci_ToolFactory or org::allbinary::graphics::j2me::workarea::tools::ToolFactory.jclinit; }

    method jclinit() {
        return if $jci_ToolFactory;
        $jci_ToolFactory = True;
        $jsf_ToolFactory__instance = JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolFactory').new.jinit_ToolFactory_0();
    }
    method jsget_instance() is rw { $jci_ToolFactory or org::allbinary::graphics::j2me::workarea::tools::ToolFactory.jclinit; $jsf_ToolFactory__instance }

    method initFields_ToolFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_selectedTool = Any;
        $!jf_tool = Any;
        $!jf_SELECTED_LABEL = 'Selected: ';
        self;
    }

    method jinit_ToolFactory_0() {
        self.jinit_Object_0();
        self.initFields_ToolFactory();
        self;
    }
    method getInstance_0() {
        $jci_ToolFactory or org::allbinary::graphics::j2me::workarea::tools::ToolFactory.jclinit;
        return $jsf_ToolFactory__instance;
    }
    method setSelectedTool_1($tool is copy) {
        {
            JR.c('org::allbinary::graphics::j2me::StatusFactory').getInstance_0().setStatus_1((JR.s($!jf_SELECTED_LABEL) ~ JR.s($tool)));
            $!jf_tool = $tool;
            CATCH { default {
                my $jcaughtN67921 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67921, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67921;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'setSelectionTool', $e);
                } else {
                    JR.throw($jcaughtN67921);
                }
            } }
        }
    }
    method getSelectedToolFactory_0() {
        JR.c('org::allbinary::graphics::j2me::StatusFactory').getInstance_0().setStatus_1((JR.s('Tool In Use: ') ~ JR.s($!jf_tool)));
        if ((($!jf_tool).defined)) {
            $!jf_selectedTool = JR.c('org::allbinary::graphics::j2me::workarea::tools::GraphicItemFactory').getInstance_0().getInstance_1($!jf_tool);
            $!jf_logUtil.putF_3((JR.s('New Tool: ') ~ JR.str($!jf_selectedTool)), self, 'getSelectedToolFactory');
            return $!jf_selectedTool;
        } else {
            return Any;
        }
    }
}


JR.register('org::allbinary::graphics::j2me::workarea::tools::ToolFactory', org::allbinary::graphics::j2me::workarea::tools::ToolFactory);

