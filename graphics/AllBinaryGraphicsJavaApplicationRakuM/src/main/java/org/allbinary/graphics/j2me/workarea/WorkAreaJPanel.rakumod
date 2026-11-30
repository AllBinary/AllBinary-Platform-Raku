# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JPanel;
need org::allbinary::graphics::j2me::workarea::WorkAreaJPanelInterface;
need org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventListener;
need java::util::EventListener;
need java::lang::Runnable;
need java::awt::event::KeyAdapter;
my $jci_WorkAreaJPanel;
my $jsf_WorkAreaJPanel__document = Any;
my $jci_WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1;

class org::allbinary::graphics::j2me::workarea::WorkAreaJPanel is javax::swing::JPanel does org::allbinary::graphics::j2me::workarea::WorkAreaJPanelInterface does org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventListener does java::util::EventListener does java::lang::Runnable {
    has $.jf_logUtil is rw = Any;
    has $.jf_canvasJPanelList is rw = Any;
    has $.jf_canvasHolderJPanel is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_selectedFrame is rw = 0;
    has $.jf_propertiesJPanel is rw = Any;
    has $.jf_workAreaJTreeJPanel is rw = Any;
    has $.jf_isPlaying is rw = False;
    has $.jf_innerJPanel is rw = Any;

    submethod TWEAK() { $jci_WorkAreaJPanel or org::allbinary::graphics::j2me::workarea::WorkAreaJPanel.jclinit; }

    method jclinit() {
        return if $jci_WorkAreaJPanel;
        $jci_WorkAreaJPanel = True;
        javax::swing::JPanel.jclinit;
    }
    method jsget_document() is rw { $jci_WorkAreaJPanel or org::allbinary::graphics::j2me::workarea::WorkAreaJPanel.jclinit; $jsf_WorkAreaJPanel__document }

    method initFields_WorkAreaJPanel() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_isPlaying = False;
        self;
    }
    method jinit_WorkAreaJPanel_4($name is copy, $dimension is copy, $x is copy, $y is copy) {
        self.jinit_JPanel_0();
        self.initFields_WorkAreaJPanel();
        {
            self.initComponents_0();
            $!jf_name = $name;
            self.initMyComponents_1($dimension);
            $!jf_workAreaJTreeJPanel = JR.c('org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel').new.jinit_WorkAreaJTreeJPanel_1($!jf_name);
            my $canvasJPanel = JR.c('org::allbinary::graphics::j2me::workarea::canvas::CanvasJPanel').new.jinit_CanvasJPanel_4($!jf_workAreaJTreeJPanel, self.getSize_0(), $x, $y);
            $!jf_canvasJPanelList.add_1($canvasJPanel);
            $!jf_selectedFrame = 0;
            $!jf_propertiesJPanel.set_1($!jf_workAreaJTreeJPanel);
            $!jf_canvasHolderJPanel.add_1($canvasJPanel);
            CATCH { default {
                my $jcaughtN78455 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78455, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78455;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN78455);
                }
            } }
        }
        self;
    }
    method jinit_WorkAreaJPanel_2($workAreaDom is copy, $dimension is copy) {
        self.jinit_JPanel_0();
        self.initFields_WorkAreaJPanel();
        {
            self.initComponents_0();
            $!jf_name = $workAreaDom.getName_0();
            self.initMyComponents_1($dimension);
            my $canvasNodeList = $workAreaDom.getCanvasNodes_0();
            my $numberOfFrames = $canvasNodeList.size_0();
            {
                my $index = 0;
                loop (; ($index < $numberOfFrames); JR.inc('INT', $index, 1)) {
                my $node = $canvasNodeList.get_1($index);
                my $canvasJPanel = JR.c('org::allbinary::graphics::j2me::workarea::canvas::CanvasJPanel').new.jinit_CanvasJPanel_3($!jf_workAreaJTreeJPanel, self.getSize_0(), JR.c('org::allbinary::graphics::j2me::workarea::canvas::CanvasDom').new.jinit_CanvasDom_1($node));
                $!jf_canvasJPanelList.add_1($canvasJPanel);
            }
            }
            $!jf_selectedFrame = 0;
            $!jf_canvasHolderJPanel.add_1(self.getCurrentFrame_0());
            $!jf_propertiesJPanel.set_1($!jf_workAreaJTreeJPanel);
            CATCH { default {
                my $jcaughtN78941 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78941, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78941;
            if (JR.c('org::allbinary::log::LOGGING').contains_1(JR.c('org::allbinary::log::LOGGING').jsget_LOADINGERROR)) {
                $!jf_logUtil.put_4('Constructor Error', self, 'WorkAreaJPanel', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN78941);
                }
            } }
        }
        self;
    }
    method initMyComponents_1($dimension is copy) {
        $!jf_workAreaJTreeJPanel = JR.c('org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel').new.jinit_WorkAreaJTreeJPanel_1($!jf_name);
        $!jf_canvasHolderJPanel = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $!jf_canvasHolderJPanel.setSize_1($dimension);
        $!jf_canvasHolderJPanel.setLayout_1(JR.c('java::awt::GridLayout').new.jinit_GridLayout_2(1, 1));
        self.setSize_1($dimension);
        $!jf_canvasJPanelList = JR.c('java::util::LinkedList').new.jinit_LinkedList_0();
        my $gridBagLayout = JR.c('org::allbinary::graphics::j2me::workarea::GridBagLayout').new.jinit_GridBagLayout_0();
        my $gridBagConstraints = JR.c('java::awt::GridBagConstraints').new.jinit_GridBagConstraints_0();
        $!jf_innerJPanel.setLayout_1($gridBagLayout);
        $gridBagConstraints.jf_gridx = 0;
        $gridBagConstraints.jf_gridy = 0;
        $gridBagConstraints.jf_gridwidth = 1;
        $gridBagConstraints.jf_fill = JR.c('java::awt::GridBagConstraints').jsget_BOTH;
        $gridBagConstraints.jf_weightx = 0.05e0;
        $gridBagConstraints.jf_weighty = 0.05e0;
        my $toolJPanel = JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel').new.jinit_ToolJPanel_0();
        $gridBagLayout.setConstraints_2($toolJPanel, $gridBagConstraints);
        $!jf_innerJPanel.add_1($toolJPanel);
        $gridBagConstraints = JR.c('java::awt::GridBagConstraints').new.jinit_GridBagConstraints_0();
        $gridBagConstraints.jf_gridx = 1;
        $gridBagConstraints.jf_gridy = 0;
        $gridBagConstraints.jf_gridwidth = 6;
        $gridBagConstraints.jf_fill = JR.c('java::awt::GridBagConstraints').jsget_BOTH;
        $gridBagConstraints.jf_weightx = 1;
        $gridBagConstraints.jf_weighty = 1;
        $gridBagLayout.setConstraints_2($!jf_canvasHolderJPanel, $gridBagConstraints);
        $!jf_innerJPanel.add_1($!jf_canvasHolderJPanel);
        $gridBagConstraints = JR.c('java::awt::GridBagConstraints').new.jinit_GridBagConstraints_0();
        $gridBagConstraints.jf_gridx = 8;
        $gridBagConstraints.jf_gridy = 0;
        $gridBagConstraints.jf_gridwidth = JR.c('java::awt::GridBagConstraints').jsget_REMAINDER;
        $gridBagConstraints.jf_fill = JR.c('java::awt::GridBagConstraints').jsget_BOTH;
        $gridBagConstraints.jf_weightx = 0.1e0;
        $gridBagConstraints.jf_weighty = 0.1e0;
        $!jf_propertiesJPanel = JR.c('org::allbinary::graphics::j2me::workarea::properties::PropertiesJPanel').new.jinit_PropertiesJPanel_0();
        $gridBagLayout.setConstraints_2($!jf_propertiesJPanel, $gridBagConstraints);
        $!jf_innerJPanel.add_1($!jf_propertiesJPanel);
        JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService').addListener_1(self);
    }
    method getCanvasHashMap_0() {
        my $canvasJPanelHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        my $size = $!jf_canvasJPanelList.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $canvasJPanel = $!jf_canvasJPanelList.get_1($index);
            $canvasJPanelHashMap.put_2($canvasJPanel.getTreeNode_0(), $index);
        }
        }
        return $canvasJPanelHashMap;
    }
    method play_0() {
        $!jf_isPlaying = True;
    }
    method stop_0() {
        $!jf_isPlaying = False;
    }
    method isPlaying_0() {
        return $!jf_isPlaying;
    }
    method getName_0() {
        return $!jf_name;
    }
    method setName_1($value is copy) {
        $!jf_name = $value;
    }
    method disableCanvas_0() {
        $!jf_canvasHolderJPanel.removeAll_0();
    }
    method enableCanvas_0() {
        $!jf_canvasHolderJPanel.add_1(self.getCurrentFrame_0());
    }
    method deselect_0() {
        self.javax::swing::JPanel::setVisible_1(False);
    }
    method select_0() {
        self.javax::swing::JPanel::setVisible_1(True);
        if ((JR.same($!jf_canvasHolderJPanel.getComponentCount_0(), 1))) {
            my $component = $!jf_canvasHolderJPanel.getComponent_1(0);
            if ((($component).defined)) {
                $component.repaint_0();
            }
        }
    }
    method changeZoom_1($factor is copy) {
        my $size = $!jf_canvasJPanelList.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $canvasJPanel = $!jf_canvasJPanelList.get_1($index);
            $canvasJPanel.getGrid_0().setZoom_1(JR.i32($canvasJPanel.getGrid_0().getZoom_0() + $factor));
        }
        }
    }
    method getCurrentFrame_0() {
        return $!jf_canvasJPanelList.get_1($!jf_selectedFrame);
    }
    method initDuplicate_1($newCanvasJPanel is copy) {
        if ((($newCanvasJPanel).defined)) {
            $!jf_canvasJPanelList.add_1($newCanvasJPanel);
            self.select_1(JR.i32($!jf_canvasJPanelList.size_0() - 1));
        }
    }
    multi method duplicate_1($treeNode is copy where { !.defined || JR.instanceOf($_, JR.c('javax::swing::tree::MutableTreeNode')) }) {
        my $canvasJPanelHashMap = self.getCanvasHashMap_0();
        if ($canvasJPanelHashMap.containsKey_1($treeNode)) {
            my $frameInteger = $canvasJPanelHashMap.get_1($treeNode);
            my $canvasJPanel = $!jf_canvasJPanelList.get_1($frameInteger.intValue_0());
            self.initDuplicate_1($canvasJPanel.duplicate_0());
        }
    }
    method autoRotate_2($increments is copy, $totalAngle is copy) {
        my $incrementAngle = (JR.idiv($totalAngle, $increments));
        {
            my $index = 1;
            loop (; ($index < $increments); JR.inc('INT', $index, 1)) {
            my $canvasJPanel = self.getCurrentFrame_0();
            my $newCanvasJPanel = $canvasJPanel.duplicate_0();
            $newCanvasJPanel.setAngle_1(JR.i32($incrementAngle * $index));
            self.initDuplicate_1($newCanvasJPanel);
        }
        }
    }
    method explodeAll_0() {
        my $canvasJPanel = self.getCurrentFrame_0();
        $canvasJPanel.explodeAll_0();
    }
    method autoExplode_2($numberOfFrames is copy, $explodeType is copy) {
        {
            my $index = 1;
            loop (; ($index < $numberOfFrames); JR.inc('INT', $index, 1)) {
            my $canvasJPanel = self.getCurrentFrame_0();
            my $newCanvasJPanel = $canvasJPanel.duplicate_0();
            $newCanvasJPanel.explode_2(JR.i32($index + 1), $explodeType);
            self.initDuplicate_1($newCanvasJPanel);
        }
        }
    }
    method autoMirror_0() {
        my $canvasJPanel = self.getCurrentFrame_0();
        my $newCanvasJPanel = $canvasJPanel.duplicate_0();
        $newCanvasJPanel.mirror_0();
        self.initDuplicate_1($newCanvasJPanel);
    }
    multi method select_1(Int $index is copy) {
        if (($index < $!jf_canvasJPanelList.size_0())) {
            my $canvasJPanel = $!jf_canvasJPanelList.get_1($index);
            if ((($canvasJPanel).defined)) {
                $!jf_canvasHolderJPanel.removeAll_0();
                $!jf_canvasHolderJPanel.add_1($canvasJPanel);
                $!jf_selectedFrame = $index;
                $canvasJPanel.changed_0();
                $!jf_canvasHolderJPanel.repaint_0();
                $canvasJPanel.repaint_0();
            }
        }
    }
    multi method select_1($treeNode is copy where { !.defined || JR.instanceOf($_, JR.c('javax::swing::tree::MutableTreeNode')) }) {
        my $canvasJPanelHashMap = self.getCanvasHashMap_0();
        my $frameInteger = $canvasJPanelHashMap.get_1($treeNode);
        if ((($frameInteger).defined)) {
            self.select_1($frameInteger.intValue_0());
        }
    }
    method getDocument_0() {
        $jci_WorkAreaJPanel or org::allbinary::graphics::j2me::workarea::WorkAreaJPanel.jclinit;
        return $jsf_WorkAreaJPanel__document;
    }
    method toDocument_0() {
        $jsf_WorkAreaJPanel__document = JR.c('org::allbinary::dom::DomHelper').getInstance_0().createDocument_0();
        my $workAreaNode = $jsf_WorkAreaJPanel__document.createElement_1(JR.c('org::allbinary::graphics::j2me::workarea::WorkAreaDom').jsget_WORKAREA);
        my $nameNode = $jsf_WorkAreaJPanel__document.createElement_1(JR.c('org::allbinary::graphics::j2me::workarea::WorkAreaDom').jsget_NAME);
        my $nameTextNode = $jsf_WorkAreaJPanel__document.createTextNode_1($!jf_name);
        $nameNode.appendChild_1($nameTextNode);
        my $framesNode = $jsf_WorkAreaJPanel__document.createElement_1(JR.c('org::allbinary::graphics::j2me::workarea::WorkAreaDom').jsget_FRAMES);
        my $size = $!jf_canvasJPanelList.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $canvasJPanel = $!jf_canvasJPanelList.get_1($index);
            $framesNode.appendChild_1($canvasJPanel.toDom_0());
        }
        }
        $workAreaNode.appendChild_1($nameNode);
        $workAreaNode.appendChild_1($framesNode);
        $jsf_WorkAreaJPanel__document.appendChild_1($workAreaNode);
        return $jsf_WorkAreaJPanel__document;
    }
    method initComponents_0() {
        $!jf_innerJPanel = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        self.setLayout_1(JR.c('java::awt::GridLayout').new.jinit_GridLayout_2(1, 1));
        $!jf_innerJPanel.addKeyListener_1(JR.c('org::allbinary::graphics::j2me::workarea::WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1').new.jinit_WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1_1(self));
        self.add_1($!jf_innerJPanel);
    }
    method innerJPanelKeyReleased_1($evt is copy) {
        JR.c('org::allbinary::graphics::j2me::StatusFactory').getInstance_0().setStatus_1('Key Pressed1');
    }
    method innerJPanelKeyPressed_1($evt is copy) {
        JR.c('org::allbinary::graphics::j2me::StatusFactory').getInstance_0().setStatus_1('Key Pressed2');
    }
    method innerJPanelKeyTyped_1($evt is copy) {
        JR.c('org::allbinary::graphics::j2me::StatusFactory').getInstance_0().setStatus_1('Key Pressed3');
    }
    method keyPressed_1($keyEvent is copy) {
        self.getCurrentFrame_0().keyPressed_1($keyEvent);
    }
    method keyReleased_1($keyEvent is copy) {
    }
    method keyTyped_1($keyEvent is copy) {
    }
    method delete_1($evt is copy) {
        my $canvasJPanelHashMap = self.getCanvasHashMap_0();
        if ($canvasJPanelHashMap.containsKey_1($evt.getTreeNode_0())) {
            $!jf_canvasHolderJPanel.removeAll_0();
            my $frameInt = $canvasJPanelHashMap.get_1($evt.getTreeNode_0());
            $!jf_canvasJPanelList.remove_1($frameInt.intValue_0());
            self.select_1($frameInt.intValue_0());
        }
    }
    multi method duplicate_1($evt is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEvent')) }) {
        self.duplicate_1($evt.getTreeNode_0());
    }
    multi method select_1($evt is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEvent')) }) {
        self.select_1($evt.getTreeNode_0());
        JR.c('org::allbinary::graphics::j2me::StatusFactory').getInstance_0().setStatus_1('Frame Selected');
    }
    method rotate_1($evt is copy) {
        my $canvasJPanelHashMap = self.getCanvasHashMap_0();
        my $treeNode = $evt.getTreeNode_0();
        my $frameInt = $canvasJPanelHashMap.get_1($evt.getTreeNode_0());
        my $canvasJPanel = $!jf_canvasJPanelList.get_1($frameInt.intValue_0());
        if ((($canvasJPanel).defined)) {
            $canvasJPanel.addAngle_1($evt.getAngle_0());
            self.select_1($frameInt.intValue_0());
        }
        JR.c('org::allbinary::graphics::j2me::StatusFactory').getInstance_0().setStatus_1('Canvas Rotated');
    }
    method explode_1($evt is copy) {
        self.explodeAll_0();
    }
    method autoExplode_1($evt is copy) {
        self.autoExplode_2(10, 0);
    }
    method center_0() {
        my $canvasJPanel = self.getCurrentFrame_0();
        $canvasJPanel.center_0();
    }
    method center_1($evt is copy) {
        self.center_0();
    }
    method run_0() {
        {
            while (True) {
                if (self.isPlaying_0()) {
                    my $size = $!jf_canvasJPanelList.size_0();
                    {
                        my $index = 0;
                        loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                        if ((!self.isPlaying_0())) {
                            last;
                        }
                        self.select_1($index);
                        JR.c('java::lang::Thread').sleep_1(100);
                    }
                    }
                } else {
                    JR.c('java::lang::Thread').sleep_1(500);
                }
                JR.c('java::lang::Thread').sleep_1(250);
            }
            CATCH { default {
                my $jcaughtN87049 = JR.caught($_);
                if (JR.instanceOf($jcaughtN87049, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN87049;
                } else {
                    JR.throw($jcaughtN87049);
                }
            } }
        }
    }
}

class org::allbinary::graphics::j2me::workarea::WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1 is java::awt::event::KeyAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1 or org::allbinary::graphics::j2me::workarea::WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1.jclinit; }

    method jclinit() {
        return if $jci_WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1;
        $jci_WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1 = True;
        java::awt::event::KeyAdapter.jclinit;
    }

    method initFields_WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1() {
        self;
    }
        method jinit_WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1_1($jouter is copy) {
            self.jinit_KeyAdapter_0();
            self.initFields_WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1();
            $!jf_jouter = $jouter;
            self;
        }
        method keyTyped_1($evt is copy) {
            $!jf_jouter.innerJPanelKeyTyped_1($evt);
        }
        method keyPressed_1($evt is copy) {
            $!jf_jouter.innerJPanelKeyPressed_1($evt);
        }
        method keyReleased_1($evt is copy) {
            $!jf_jouter.innerJPanelKeyReleased_1($evt);
        }
}


JR.register('org::allbinary::graphics::j2me::workarea::WorkAreaJPanel', org::allbinary::graphics::j2me::workarea::WorkAreaJPanel);
JR.register('org::allbinary::graphics::j2me::workarea::WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1', org::allbinary::graphics::j2me::workarea::WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1);

