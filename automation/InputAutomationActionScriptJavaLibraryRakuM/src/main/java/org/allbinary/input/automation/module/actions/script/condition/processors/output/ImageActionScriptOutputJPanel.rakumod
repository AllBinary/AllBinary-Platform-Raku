# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.actions.script.condition.processors.output
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JPanel;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need javax::swing::AbstractListModel;
need java::awt::event::ActionListener;
my $jci_ImageActionScriptOutputJPanel;
my $jci_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1;
my $jci_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2;
my $jci_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3;
my $jci_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4;

class org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel is javax::swing::JPanel {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_capturedImageActionScriptOutputInterface is rw = Any;
    has $.jf_capturedImageActionJButton is rw = Any;
    has $.jf_capturedImageActionJDialog is rw = Any;
    has $.jf_displayJCheckBox is rw = Any;
    has $.jf_itemTypesJList is rw = Any;
    has $.jf_jLabel1 is rw = Any;
    has $.jf_jScrollPane1 is rw = Any;
    has $.jf_okJButton is rw = Any;
    has $.jf_saveJCheckBox is rw = Any;
    has $.jf_titleJLabel is rw = Any;

    submethod TWEAK() { $jci_ImageActionScriptOutputJPanel or org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel.jclinit; }

    method jclinit() {
        return if $jci_ImageActionScriptOutputJPanel;
        $jci_ImageActionScriptOutputJPanel = True;
        javax::swing::JPanel.jclinit;
    }

    method initFields_ImageActionScriptOutputJPanel() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_ImageActionScriptOutputJPanel_1($capturedImageActionScriptOutputInterface is copy) {
        self.jinit_JPanel_0();
        self.initFields_ImageActionScriptOutputJPanel();
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_CONSTRUCTOR);
        self.initComponents_0();
        $!jf_capturedImageActionScriptOutputInterface = $capturedImageActionScriptOutputInterface;
        self.set_0();
        self;
    }
    method set_0() {
        self.setImageTypeJlistModel_0();
        my $imageTypes = $!jf_capturedImageActionScriptOutputInterface.getImageTypes_0();
        my $vector = $imageTypes.getVector_0();
        my $selectedArray = JR.newArray($vector.size_0(), 0);
        my $size = $vector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $imageType = $vector.get_1($index);
            $selectedArray[JR.postInc('INT', $index, 1)] = $imageType.getIndex_0();
        }
        }
        $!jf_itemTypesJList.setSelectedIndices_1($selectedArray);
        if ($!jf_capturedImageActionScriptOutputInterface.isSaved_0()) {
            $!jf_saveJCheckBox.setSelected_1(True);
        }
        if ($!jf_capturedImageActionScriptOutputInterface.isSaved_0()) {
            $!jf_displayJCheckBox.setSelected_1(True);
        }
        $!jf_capturedImageActionScriptOutputInterface.log_0();
    }
    method update_0() {
        my $anyType = $!jf_itemTypesJList.getSelectedValues_0();
        my $imageTypes = JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageTypes').valueOf_1($anyType);
        $!jf_capturedImageActionScriptOutputInterface.setImageTypes_1($imageTypes);
        if ($!jf_saveJCheckBox.isSelected_0()) {
            $!jf_capturedImageActionScriptOutputInterface.setSaved_1(True);
        } else {
            $!jf_capturedImageActionScriptOutputInterface.setSaved_1(False);
        }
        if ($!jf_displayJCheckBox.isSelected_0()) {
            $!jf_capturedImageActionScriptOutputInterface.setDisplay_1(True);
        } else {
            $!jf_capturedImageActionScriptOutputInterface.setDisplay_1(False);
        }
        $!jf_capturedImageActionScriptOutputInterface.log_0();
    }
    method setImageTypeJlistModel_0() {
        my $defaultListModel = JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::DefaultListModel').new.jinit_DefaultListModel_0();
        my $vector = JR.c('org::allbinary::input::media::image::InputImageType').getAllAsVector_0();
        my $size = $vector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $imageType = $vector.get_1($index);
            $defaultListModel.addElement_1($imageType.getName_0());
        }
        }
        $!jf_itemTypesJList.setModel_1($defaultListModel);
    }
    method getCapturedImageActionJDialog_0() {
        return $!jf_capturedImageActionJDialog;
    }
    method setCapturedImageActionJDialog_1($capturedImageActionJDialog is copy) {
        $!jf_capturedImageActionJDialog = $capturedImageActionJDialog;
    }
    method initComponents_0() {
        $!jf_capturedImageActionJDialog = JR.c('javax::swing::JDialog').new.jinit_JDialog_0();
        $!jf_titleJLabel = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_okJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_saveJCheckBox = JR.c('javax::swing::JCheckBox').new.jinit_JCheckBox_0();
        $!jf_displayJCheckBox = JR.c('javax::swing::JCheckBox').new.jinit_JCheckBox_0();
        $!jf_jScrollPane1 = JR.c('javax::swing::JScrollPane').new.jinit_JScrollPane_0();
        $!jf_itemTypesJList = JR.c('javax::swing::JList').new.jinit_JList_0();
        $!jf_capturedImageActionJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_jLabel1 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_capturedImageActionJDialog.setMinimumSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(250, 250));
        $!jf_titleJLabel.setText_1('Image Output Options');
        $!jf_okJButton.setText_1('OK');
        $!jf_okJButton.addActionListener_1(JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1').new.jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1_1(self));
        $!jf_saveJCheckBox.setText_1('Save To File');
        $!jf_saveJCheckBox.setBorder_1(JR.c('javax::swing::BorderFactory').createEmptyBorder_4(0, 0, 0, 0));
        $!jf_saveJCheckBox.setMargin_1(JR.c('java::awt::Insets').new.jinit_Insets_4(0, 0, 0, 0));
        $!jf_displayJCheckBox.setText_1('Display');
        $!jf_displayJCheckBox.setBorder_1(JR.c('javax::swing::BorderFactory').createEmptyBorder_4(0, 0, 0, 0));
        $!jf_displayJCheckBox.setMargin_1(JR.c('java::awt::Insets').new.jinit_Insets_4(0, 0, 0, 0));
        $!jf_displayJCheckBox.addActionListener_1(JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2').new.jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2_1(self));
        $!jf_itemTypesJList.setModel_1(JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3').new.jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3_0());
        $!jf_jScrollPane1.setViewportView_1($!jf_itemTypesJList);
        my $capturedImageActionJDialogLayout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1($!jf_capturedImageActionJDialog.getContentPane_0());
        $!jf_capturedImageActionJDialog.getContentPane_0().setLayout_1($capturedImageActionJDialogLayout);
        $capturedImageActionJDialogLayout.setHorizontalGroup_1($capturedImageActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($capturedImageActionJDialogLayout.createSequentialGroup_0().addGroup_1($capturedImageActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($capturedImageActionJDialogLayout.createSequentialGroup_0().addGap_3(61, 61, 61).addComponent_1($!jf_titleJLabel)).addGroup_1($capturedImageActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addGroup_1($capturedImageActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($capturedImageActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addComponent_1($!jf_displayJCheckBox).addComponent_2($!jf_saveJCheckBox, JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING)).addGroup_1($capturedImageActionJDialogLayout.createSequentialGroup_0().addGap_3(84, 84, 84).addComponent_1($!jf_okJButton)))).addGroup_1($capturedImageActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addComponent_4($!jf_jScrollPane1, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 216, JR.c('java::lang::Short').jsget_MAX_VALUE))).addContainerGap_0()));
        $capturedImageActionJDialogLayout.setVerticalGroup_1($capturedImageActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($capturedImageActionJDialogLayout.createSequentialGroup_0().addComponent_1($!jf_titleJLabel).addGap_3(5, 5, 5).addComponent_4($!jf_jScrollPane1, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 105, JR.c('java::lang::Short').jsget_MAX_VALUE).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_saveJCheckBox).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_displayJCheckBox).addGap_3(9, 9, 9).addComponent_1($!jf_okJButton).addContainerGap_0()));
        self.setMinimumSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(100, 0));
        $!jf_capturedImageActionJButton.setText_1('Edit');
        $!jf_capturedImageActionJButton.addActionListener_1(JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4').new.jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4_1(self));
        $!jf_jLabel1.setText_1('Capture Image:');
        my $layout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1(self);
        self.setLayout_1($layout);
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createSequentialGroup_0().addComponent_1($!jf_jLabel1).addPreferredGap_3(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_1($!jf_capturedImageActionJButton)));
        $layout.setVerticalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_jLabel1).addComponent_1($!jf_capturedImageActionJButton)));
    }
    method displayJCheckBoxActionPerformed_1($evt is copy) {
    }
    method okJButtonActionPerformed_1($evt is copy) {
        self.update_0();
        self.getCapturedImageActionJDialog_0().setVisible_1(False);
    }
    method capturedImageActionJButtonActionPerformed_1($evt is copy) {
        self.getCapturedImageActionJDialog_0().setVisible_1(True);
    }
}

class org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1 or org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1.jclinit; }

    method jclinit() {
        return if $jci_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1;
        $jci_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1 = True;
    }

    method initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1() {
        self;
    }
        method jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.okJButtonActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2 or org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2.jclinit; }

    method jclinit() {
        return if $jci_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2;
        $jci_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2 = True;
    }

    method initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2() {
        self;
    }
        method jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.displayJCheckBoxActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3 is javax::swing::AbstractListModel {
    has $.jf_strings is rw = Any;

    submethod TWEAK() { $jci_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3 or org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3.jclinit; }

    method jclinit() {
        return if $jci_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3;
        $jci_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3 = True;
        javax::swing::AbstractListModel.jclinit;
    }

    method initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3() {
        self;
    }
        method jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3_0() {
            self.jinit_AbstractListModel_0();
            self.initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3();
            $!jf_strings = ['Item 1', 'Item 2', 'Item 3', 'Item 4', 'Item 5',];
            self;
        }
        method getSize_0() {
            return $!jf_strings.elems;
        }
        method getElementAt_1($i is copy) {
            return $!jf_strings[$i];
        }
}

class org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4 or org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4.jclinit; }

    method jclinit() {
        return if $jci_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4;
        $jci_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4 = True;
    }

    method initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4() {
        self;
    }
        method jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.capturedImageActionJButtonActionPerformed_1($evt);
        }
}


JR.register('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel', org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel);
JR.register('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1', org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1);
JR.register('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2', org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2);
JR.register('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3', org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3);
JR.register('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4', org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4);

