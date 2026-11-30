# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JPanel;
need org::allbinary::input::automation::actions::script::JTreeInterface;
need java::awt::event::MouseAdapter;
my $jci_GenericProfileActionScriptJPanel;
my $jci_GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1;

class org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScriptJPanel is javax::swing::JPanel does org::allbinary::input::automation::actions::script::JTreeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_defaultMutableTreeNode is rw = Any;
    has $.jf_genericProfileActionScript is rw = Any;
    has $.jf_actionScriptJTree is rw = Any;
    has $.jf_jScrollPane1 is rw = Any;

    submethod TWEAK() { $jci_GenericProfileActionScriptJPanel or org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScriptJPanel.jclinit; }

    method jclinit() {
        return if $jci_GenericProfileActionScriptJPanel;
        $jci_GenericProfileActionScriptJPanel = True;
        javax::swing::JPanel.jclinit;
    }

    method initFields_GenericProfileActionScriptJPanel() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_defaultMutableTreeNode = JR.c('javax::swing::tree::DefaultMutableTreeNode').new.jinit_DefaultMutableTreeNode_1('Root');
        self;
    }
    method jinit_GenericProfileActionScriptJPanel_0() {
        self.jinit_JPanel_0();
        self.initFields_GenericProfileActionScriptJPanel();
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_CONSTRUCTOR);
        self.initComponents_0();
        self;
    }
    method updateJTree_0() {
        my $defaultTreeModel = JR.c('javax::swing::tree::DefaultTreeModel').new.jinit_DefaultTreeModel_1(self.getGenericProfileActionScript_0());
        self.getActionScriptJTree_0().setModel_1($defaultTreeModel);
        self.repaint_0();
        $!jf_logUtil.putF_3('Updated UI', self, 'updateJTree');
    }
    method getGenericProfileActionScript_0() {
        return $!jf_genericProfileActionScript;
    }
    method setGenericProfileActionScript_1($genericProfileActionScript is copy) {
        $!jf_genericProfileActionScript = $genericProfileActionScript;
    }
    method getActionScriptJTree_0() {
        return $!jf_actionScriptJTree;
    }
    method setActionScriptJTree_1($actionScriptJTree is copy) {
        $!jf_actionScriptJTree = $actionScriptJTree;
    }
    method initComponents_0() {
        $!jf_jScrollPane1 = JR.c('javax::swing::JScrollPane').new.jinit_JScrollPane_0();
        $!jf_actionScriptJTree = JR.c('javax::swing::JTree').new.jinit_JTree_0();
        self.setLayout_1(JR.c('java::awt::GridLayout').new.jinit_GridLayout_2(1, 0));
        $!jf_actionScriptJTree.setPreferredSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(500, 500));
        $!jf_actionScriptJTree.addMouseListener_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1').new.jinit_GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1_1(self));
        $!jf_jScrollPane1.setViewportView_1($!jf_actionScriptJTree);
        self.add_1($!jf_jScrollPane1);
    }
    method actionScriptJTreeMouseReleased_1($evt is copy) {
        my $button = $evt.getButton_0();
        if ((JR.same($button, JR.c('java::awt::event::MouseEvent').jsget_BUTTON3))) {
            my $treePath = self.getActionScriptJTree_0().getSelectionPath_0();
            if ((($treePath).defined)) {
                my $anyType = $treePath.getLastPathComponent_0();
                if (JR.instanceOf($anyType, JR.c('org::allbinary::input::automation::actions::script::condition::CustomTreeNodeInterface'))) {
                    my $customTreeNodeInterface = $anyType;
                    my $jPopupMenu = $customTreeNodeInterface.getJPopupMenu_0();
                    $jPopupMenu.show_3($evt.getSource_0(), $evt.getX_0(), $evt.getY_0());
                }
            }
        }
    }
    method actionScriptJTreeMouseClicked_1($evt is copy) {
    }
}

class org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1 is java::awt::event::MouseAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1 or org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1.jclinit; }

    method jclinit() {
        return if $jci_GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1;
        $jci_GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1 = True;
        java::awt::event::MouseAdapter.jclinit;
    }

    method initFields_GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1() {
        self;
    }
        method jinit_GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1_1($jouter is copy) {
            self.jinit_MouseAdapter_0();
            self.initFields_GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1();
            $!jf_jouter = $jouter;
            self;
        }
        method mouseClicked_1($evt is copy) {
            $!jf_jouter.actionScriptJTreeMouseClicked_1($evt);
        }
        method mouseReleased_1($evt is copy) {
            $!jf_jouter.actionScriptJTreeMouseReleased_1($evt);
        }
}


JR.register('org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScriptJPanel', org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScriptJPanel);
JR.register('org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1', org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1);

