# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JPanel;
need java::awt::event::MouseAdapter;
need javax::swing::event::PopupMenuListener;
need java::awt::event::MouseAdapter;
need java::awt::event::MouseAdapter;
need java::awt::event::MouseAdapter;
need java::awt::event::MouseAdapter;
my $jci_WorkAreaJTreeJPanel;
my $jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1;
my $jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1;
my $jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2;
my $jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3;
my $jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4;
my $jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5;

class org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel is javax::swing::JPanel {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_rootTreeNode is rw = Any;
    has $.jf_workAreaJTree is rw = Any;
    has $.jf_highlightedBasicArrayList is rw = Any;
    has $.jf_copyJMenuItem is rw = Any;
    has $.jf_deleteJMenuItem is rw = Any;
    has $.jf_itemJPopupMenu is rw = Any;
    has $.jf_itemJScrollPane1 is rw = Any;
    has $.jf_rotateJMenuItem is rw = Any;
    has $.jf_workAreaPropertiesJPanel is rw = Any;

    submethod TWEAK() { $jci_WorkAreaJTreeJPanel or org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel.jclinit; }

    method jclinit() {
        return if $jci_WorkAreaJTreeJPanel;
        $jci_WorkAreaJTreeJPanel = True;
        javax::swing::JPanel.jclinit;
    }

    method initFields_WorkAreaJTreeJPanel() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_WorkAreaJTreeJPanel_1($workAreaName is copy) {
        self.jinit_JPanel_0();
        self.initFields_WorkAreaJTreeJPanel();
        self.initComponents_0();
        $!jf_rootTreeNode = JR.c('javax::swing::tree::DefaultMutableTreeNode').new.jinit_DefaultMutableTreeNode_1($workAreaName);
        $!jf_workAreaPropertiesJPanel.removeAll_0();
        self.updateTree_0();
        $!jf_highlightedBasicArrayList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method add_1($treeNode is copy) {
        $!jf_rootTreeNode.add_1($treeNode);
    }
    method updateTree_0() {
        $!jf_workAreaJTree = JR.c('org::allbinary::graphics::j2me::workarea::JTree').new.jinit_JTree_1($!jf_rootTreeNode);
        $!jf_workAreaJTree.addMouseListener_1(JR.c('org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1').new.jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1_1(self));
        $!jf_workAreaPropertiesJPanel.removeAll_0();
        $!jf_workAreaPropertiesJPanel.add_1($!jf_workAreaJTree);
    }
    multi method getNode_1($treePathArray is copy where { !.defined || $_ ~~ Positional }) {
        my $basicArrayList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        if ((($treePathArray).defined)) {
            {
                my $index = 0;
                loop (; ($index < $treePathArray.elems); JR.inc('INT', $index, 1)) {
                $basicArrayList.add_1(self.getNode_1($treePathArray[$index]));
            }
            }
        }
        return $basicArrayList;
    }
    multi method getNode_1($treePath is copy where { !.defined || JR.instanceOf($_, JR.c('javax::swing::tree::TreePath')) }) {
        if ((($treePath).defined)) {
            my $obj = $treePath.getPath_0();
            if ((($obj).defined)) {
                my $node = $obj[JR.i32($obj.elems - 1)];
                return $node;
            }
        }
        return Any;
    }
    method deselectAll_0() {
        my $size = $!jf_highlightedBasicArrayList.size_0();
        $!jf_logUtil.putF_3((JR.s('size: ') ~ JR.str($size)), self, 'deselectAll');
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $node = $!jf_highlightedBasicArrayList.get_1($index);
            JR.c('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService').fire_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEvent').new.jinit_MyGraphicItemEvent_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventSource').new.jinit_MyGraphicItemEventSource_2(JR.c('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService').jsget_DESELECT, $node)));
        }
        }
        $!jf_highlightedBasicArrayList.clear_0();
    }
    method selectGraphicItem_1($node is copy) {
        $!jf_highlightedBasicArrayList.add_1($node);
        JR.c('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService').fire_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEvent').new.jinit_MyGraphicItemEvent_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventSource').new.jinit_MyGraphicItemEventSource_2(JR.c('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService').jsget_SELECT, $node)));
    }
    method removeGraphicItem_1($node is copy) {
        JR.c('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService').fire_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEvent').new.jinit_MyGraphicItemEvent_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventSource').new.jinit_MyGraphicItemEventSource_2(JR.c('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService').jsget_DELETE, $node)));
    }
    method removeCanvas_1($node is copy) {
        JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService').fire_1(JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEvent').new.jinit_MyCanvasEvent_1(JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventSource').new.jinit_MyCanvasEventSource_2(JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService').jsget_DELETE, $node)));
    }
    method remove_1($treePath is copy) {
        my $node = self.getNode_1($treePath);
        if ((($node).defined)) {
            if (JR.instanceOf($node.getUserObject_0(), JR.c('org::allbinary::graphics::j2me::workarea::canvas::CanvasTreeLabel'))) {
                self.removeCanvas_1($node);
            } else {
                self.removeGraphicItem_1($node);
            }
        }
        my $parent = $node.getParent_0();
        $parent.remove_1($node);
    }
    method copy_0() {
        my $treePath = $!jf_workAreaJTree.getSelectionPath_0();
        self.copy_1($treePath);
        self.updateTree_0();
        self.expand_0();
        self.repaint_0();
    }
    method copy_1($treePath is copy) {
        my $node = self.getNode_1($treePath);
        if ((($node).defined)) {
            if (JR.instanceOf($node.getUserObject_0(), JR.c('org::allbinary::graphics::j2me::workarea::canvas::CanvasTreeLabel'))) {
                JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService').fire_1(JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEvent').new.jinit_MyCanvasEvent_1(JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventSource').new.jinit_MyCanvasEventSource_2(JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService').jsget_DUPLICATE, $node)));
            } else {
                JR.c('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService').fire_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEvent').new.jinit_MyGraphicItemEvent_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventSource').new.jinit_MyGraphicItemEventSource_2(JR.c('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService').jsget_DUPLICATE, $node)));
            }
        }
    }
    method rotate_2($treePath is copy, $angle is copy) {
        my $node = self.getNode_1($treePath);
        if ((($node).defined)) {
            if (JR.instanceOf($node.getUserObject_0(), JR.c('org::allbinary::graphics::j2me::workarea::canvas::CanvasTreeLabel'))) {
                JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService').fire_1(JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEvent').new.jinit_MyCanvasEvent_1(JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventSource').new.jinit_MyCanvasEventSource_3(JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService').jsget_ROTATE, $angle, $node)));
            } else {
                JR.c('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService').fire_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEvent').new.jinit_MyGraphicItemEvent_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventSource').new.jinit_MyGraphicItemEventSource_3(JR.c('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService').jsget_ROTATE, $angle, $node)));
            }
        }
    }
    method getRootTreeNode_0() {
        return $!jf_rootTreeNode;
    }
    method expand_0() {
        $!jf_workAreaJTree.expandRow_1(0);
        $!jf_workAreaJTree.expandRow_1(1);
    }
    method expand_1($treePath is copy) {
        $!jf_workAreaJTree.expandPath_1($treePath);
    }
    method initComponents_0() {
        $!jf_itemJPopupMenu = JR.c('javax::swing::JPopupMenu').new.jinit_JPopupMenu_0();
        $!jf_deleteJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_copyJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_rotateJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_itemJScrollPane1 = JR.c('javax::swing::JScrollPane').new.jinit_JScrollPane_0();
        $!jf_workAreaPropertiesJPanel = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $!jf_itemJPopupMenu.addPopupMenuListener_1(JR.c('org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1').new.jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1_1(self));
        $!jf_deleteJMenuItem.setText_1('Delete');
        $!jf_deleteJMenuItem.addMouseListener_1(JR.c('org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2').new.jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2_1(self));
        $!jf_itemJPopupMenu.add_1($!jf_deleteJMenuItem);
        $!jf_copyJMenuItem.setText_1('Copy');
        $!jf_copyJMenuItem.addMouseListener_1(JR.c('org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3').new.jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3_1(self));
        $!jf_itemJPopupMenu.add_1($!jf_copyJMenuItem);
        $!jf_rotateJMenuItem.setText_1('Rotate 45*');
        $!jf_rotateJMenuItem.addMouseListener_1(JR.c('org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4').new.jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4_1(self));
        $!jf_itemJPopupMenu.add_1($!jf_rotateJMenuItem);
        self.setLayout_1(JR.c('java::awt::GridLayout').new.jinit_GridLayout_2(1, 1));
        $!jf_workAreaPropertiesJPanel.addMouseListener_1(JR.c('org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5').new.jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5_1(self));
        $!jf_workAreaPropertiesJPanel.setLayout_1(JR.c('java::awt::GridLayout').new.jinit_GridLayout_2(1, 0));
        $!jf_itemJScrollPane1.setViewportView_1($!jf_workAreaPropertiesJPanel);
        self.add_1($!jf_itemJScrollPane1);
    }
    method rotateJMenuItemMousePressed_1($evt is copy) {
        {
            my $treePath = $!jf_workAreaJTree.getSelectionPath_0();
            self.rotate_2($treePath, 45);
            self.updateTree_0();
            self.expand_0();
            self.repaint_0();
            CATCH { default {
                my $jcaughtN77203 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77203, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77203;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'rotateJMenuItemMousePressed', $e);
                } else {
                    JR.throw($jcaughtN77203);
                }
            } }
        }
    }
    method workAreaJTreeMousePressed_1($evt is copy) {
        {
            my $selectedTreePathArray = $!jf_workAreaJTree.getSelectionPaths_0();
            my $list = self.getNode_1($selectedTreePathArray);
            if (($list.size_0() > 0)) {
                if ((JR.same((JR.bitop('BINARY_AND', $evt.getModifiers_0(), $evt.jf_BUTTON3_MASK)), $evt.jf_BUTTON3_MASK))) {
                    {
                        my $index = 0;
                        loop (; ($index < $selectedTreePathArray.elems); JR.inc('INT', $index, 1)) {
                        my $defaultMutableTreeNode = $list.get_1($index);
                        if (JR.instanceOf($defaultMutableTreeNode.getUserObject_0(), JR.c('org::allbinary::graphics::j2me::workarea::canvas::CanvasTreeLabel'))) {
                            $!jf_itemJPopupMenu.show_3(self, $evt.getX_0(), $evt.getY_0());
                        } else {
                            $!jf_itemJPopupMenu.show_3(self, $evt.getX_0(), $evt.getY_0());
                        }
                    }
                    }
                }
                if ((JR.same((JR.bitop('BINARY_AND', $evt.getModifiers_0(), $evt.jf_BUTTON1_MASK)), $evt.jf_BUTTON1_MASK))) {
                    self.deselectAll_0();
                    {
                        my $index = 0;
                        loop (; ($index < $selectedTreePathArray.elems); JR.inc('INT', $index, 1)) {
                        my $defaultMutableTreeNode = $list.get_1($index);
                        if (JR.instanceOf($defaultMutableTreeNode.getUserObject_0(), JR.c('org::allbinary::graphics::j2me::workarea::canvas::CanvasTreeLabel'))) {
                            JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService').fire_1(JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEvent').new.jinit_MyCanvasEvent_1(JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventSource').new.jinit_MyCanvasEventSource_2(JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService').jsget_SELECT, $defaultMutableTreeNode)));
                        } else {
                            self.selectGraphicItem_1($defaultMutableTreeNode);
                        }
                    }
                    }
                }
            }
            CATCH { default {
                my $jcaughtN77493 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77493, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77493;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'workAreaJTreeMousePressed', $e);
                } else {
                    JR.throw($jcaughtN77493);
                }
            } }
        }
    }
    method itemJPopupMenuPopupMenuWillBecomeInvisible_1($evt is copy) {
    }
    method itemJPopupMenuPopupMenuWillBecomeVisible_1($evt is copy) {
    }
    method copyJMenuItemMousePressed_1($evt is copy) {
        {
            self.copy_0();
            CATCH { default {
                my $jcaughtN78702 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78702, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78702;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'copyJMenuItemMousePressed', $e);
                } else {
                    JR.throw($jcaughtN78702);
                }
            } }
        }
    }
    method deleteJMenuItemMousePressed_1($evt is copy) {
        {
            my $selectedTreePathArray = $!jf_workAreaJTree.getSelectionPaths_0();
            {
                my $index = 0;
                loop (; ($index < $selectedTreePathArray.elems); JR.inc('INT', $index, 1)) {
                my $treePath = $selectedTreePathArray[$index];
                self.remove_1($treePath);
                self.updateTree_0();
                self.expand_0();
                self.repaint_0();
            }
            }
            CATCH { default {
                my $jcaughtN78886 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78886, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78886;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'deleteJMenuItemMousePressed', $e);
                } else {
                    JR.throw($jcaughtN78886);
                }
            } }
        }
    }
    method workAreaPropertiesJPanelMousePressed_1($evt is copy) {
    }
}

class org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1 is java::awt::event::MouseAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1 or org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1.jclinit; }

    method jclinit() {
        return if $jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1;
        $jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1 = True;
        java::awt::event::MouseAdapter.jclinit;
    }

    method initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1() {
        self;
    }
        method jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1_1($jouter is copy) {
            self.jinit_MouseAdapter_0();
            self.initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1();
            $!jf_jouter = $jouter;
            self;
        }
        method mousePressed_1($evt is copy) {
            $!jf_jouter.workAreaJTreeMousePressed_1($evt);
        }
}

class org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1 is java::lang::Object does javax::swing::event::PopupMenuListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1 or org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1.jclinit; }

    method jclinit() {
        return if $jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1;
        $jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1 = True;
    }

    method initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1() {
        self;
    }
        method jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1();
            $!jf_jouter = $jouter;
            self;
        }
        method popupMenuCanceled_1($evt is copy) {
        }
        method popupMenuWillBecomeInvisible_1($evt is copy) {
            $!jf_jouter.itemJPopupMenuPopupMenuWillBecomeInvisible_1($evt);
        }
        method popupMenuWillBecomeVisible_1($evt is copy) {
            $!jf_jouter.itemJPopupMenuPopupMenuWillBecomeVisible_1($evt);
        }
}

class org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2 is java::awt::event::MouseAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2 or org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2.jclinit; }

    method jclinit() {
        return if $jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2;
        $jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2 = True;
        java::awt::event::MouseAdapter.jclinit;
    }

    method initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2() {
        self;
    }
        method jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2_1($jouter is copy) {
            self.jinit_MouseAdapter_0();
            self.initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2();
            $!jf_jouter = $jouter;
            self;
        }
        method mousePressed_1($evt is copy) {
            $!jf_jouter.deleteJMenuItemMousePressed_1($evt);
        }
}

class org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3 is java::awt::event::MouseAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3 or org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3.jclinit; }

    method jclinit() {
        return if $jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3;
        $jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3 = True;
        java::awt::event::MouseAdapter.jclinit;
    }

    method initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3() {
        self;
    }
        method jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3_1($jouter is copy) {
            self.jinit_MouseAdapter_0();
            self.initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3();
            $!jf_jouter = $jouter;
            self;
        }
        method mousePressed_1($evt is copy) {
            $!jf_jouter.copyJMenuItemMousePressed_1($evt);
        }
}

class org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4 is java::awt::event::MouseAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4 or org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4.jclinit; }

    method jclinit() {
        return if $jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4;
        $jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4 = True;
        java::awt::event::MouseAdapter.jclinit;
    }

    method initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4() {
        self;
    }
        method jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4_1($jouter is copy) {
            self.jinit_MouseAdapter_0();
            self.initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4();
            $!jf_jouter = $jouter;
            self;
        }
        method mousePressed_1($evt is copy) {
            $!jf_jouter.rotateJMenuItemMousePressed_1($evt);
        }
}

class org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5 is java::awt::event::MouseAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5 or org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5.jclinit; }

    method jclinit() {
        return if $jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5;
        $jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5 = True;
        java::awt::event::MouseAdapter.jclinit;
    }

    method initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5() {
        self;
    }
        method jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5_1($jouter is copy) {
            self.jinit_MouseAdapter_0();
            self.initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5();
            $!jf_jouter = $jouter;
            self;
        }
        method mousePressed_1($evt is copy) {
            $!jf_jouter.workAreaPropertiesJPanelMousePressed_1($evt);
        }
}


JR.register('org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel', org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel);
JR.register('org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1', org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1);
JR.register('org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1', org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1);
JR.register('org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2', org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2);
JR.register('org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3', org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3);
JR.register('org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4', org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4);
JR.register('org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5', org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5);

