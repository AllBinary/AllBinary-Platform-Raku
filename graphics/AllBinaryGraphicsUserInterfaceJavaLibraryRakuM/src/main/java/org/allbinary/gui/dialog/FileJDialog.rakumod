# Generated Code Do Not Modify
# package org.allbinary.gui.dialog
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JDialog;
need java::awt::event::ActionListener;
need org::allbinary::thread::ARunnable;
my $jci_FileJDialog;
my $jci_FileJDialog_FileJDialog_Anon_initComponents_1;
my $jci_FileJDialog_FileJDialog_Anon_main_1;

class org::allbinary::gui::dialog::FileJDialog is javax::swing::JDialog {
    has $.jf_logUtil is rw = Any;
    has $.jf_finishedListenerInterface is rw = Any;
    has $.jf_jFileChooser1 is rw = Any;

    submethod TWEAK() { $jci_FileJDialog or org::allbinary::gui::dialog::FileJDialog.jclinit; }

    method jclinit() {
        return if $jci_FileJDialog;
        $jci_FileJDialog = True;
        javax::swing::JDialog.jclinit;
    }

    method initFields_FileJDialog() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_FileJDialog_0() {
        self.jinit_JDialog_0();
        self.initFields_FileJDialog();
        self.initComponents_0();
        self.getJFileChooser1_0().setMultiSelectionEnabled_1(True);
        self;
    }
    method jinit_FileJDialog_2($parent is copy, $modal is copy) {
        self.jinit_JDialog_2($parent, $modal);
        self.initFields_FileJDialog();
        self.initComponents_0();
        self.getJFileChooser1_0().setMultiSelectionEnabled_1(True);
        self;
    }
    method addFinishedListener_1($finishedListenerInterface is copy) {
        $!jf_finishedListenerInterface = $finishedListenerInterface;
    }
    method initComponents_0() {
        $!jf_jFileChooser1 = JR.c('javax::swing::JFileChooser').new.jinit_JFileChooser_0();
        self.setDefaultCloseOperation_1(JR.c('javax::swing::WindowConstants').jsget_DISPOSE_ON_CLOSE);
        $!jf_jFileChooser1.addActionListener_1(JR.c('org::allbinary::gui::dialog::FileJDialog_FileJDialog_Anon_initComponents_1').new.jinit_FileJDialog_FileJDialog_Anon_initComponents_1_1(self));
        my $layout = JR.c('org::allbinary::gui::dialog::GroupLayout').new.jinit_GroupLayout_1(self.getContentPane_0());
        self.getContentPane_0().setLayout_1($layout);
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1(JR.c('org::allbinary::gui::dialog::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_LEADING).add_2(JR.c('org::allbinary::gui::dialog::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_TRAILING, $layout.createSequentialGroup_0().addContainerGap_2(JR.c('org::allbinary::gui::dialog::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE).add_4($!jf_jFileChooser1, JR.c('org::allbinary::gui::dialog::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_PREFERRED_SIZE, JR.c('org::allbinary::gui::dialog::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_DEFAULT_SIZE, JR.c('org::allbinary::gui::dialog::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_PREFERRED_SIZE).addContainerGap_0()));
        $layout.setVerticalGroup_1($layout.createParallelGroup_1(JR.c('org::allbinary::gui::dialog::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_LEADING).add_1($layout.createSequentialGroup_0().addContainerGap_0().add_4($!jf_jFileChooser1, JR.c('org::allbinary::gui::dialog::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_PREFERRED_SIZE, 357, JR.c('org::allbinary::gui::dialog::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_PREFERRED_SIZE).addContainerGap_2(JR.c('org::allbinary::gui::dialog::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE)));
        self.pack_0();
    }
    method jFileChooser1ActionPerformed_1($evt is copy) {
        $!jf_logUtil.putF_3((JR.s('Starting Action Command: ') ~ JR.str($evt.getActionCommand_0())), self, 'ActionPerformed');
        my $files = self.getJFileChooser1_0().getSelectedFiles_0();
        if ((JR.same($evt.getActionCommand_0(), self.getJFileChooser1_0().jf_CANCEL_SELECTION))) {
            self.setVisible_1(False);
        }
        if ((JR.same($evt.getActionCommand_0(), self.getJFileChooser1_0().jf_APPROVE_SELECTION))) {
            if (((($files).defined) && ($files.elems > 0))) {
                $!jf_finishedListenerInterface.onFiles_1($files);
            }
        }
    }
    method main_1($args is copy) {
        $jci_FileJDialog or org::allbinary::gui::dialog::FileJDialog.jclinit;
        JR.c('java::awt::EventQueue').invokeLater_1(JR.c('org::allbinary::gui::dialog::FileJDialog_FileJDialog_Anon_main_1').new.jinit_FileJDialog_FileJDialog_Anon_main_1_0());
    }
    method getJFileChooser1_0() {
        return $!jf_jFileChooser1;
    }
    method setJFileChooser1_1($jFileChooser1 is copy) {
        $!jf_jFileChooser1 = $jFileChooser1;
    }
}

class org::allbinary::gui::dialog::FileJDialog_FileJDialog_Anon_initComponents_1 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_FileJDialog_FileJDialog_Anon_initComponents_1 or org::allbinary::gui::dialog::FileJDialog_FileJDialog_Anon_initComponents_1.jclinit; }

    method jclinit() {
        return if $jci_FileJDialog_FileJDialog_Anon_initComponents_1;
        $jci_FileJDialog_FileJDialog_Anon_initComponents_1 = True;
    }

    method initFields_FileJDialog_FileJDialog_Anon_initComponents_1() {
        self;
    }
        method jinit_FileJDialog_FileJDialog_Anon_initComponents_1_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_FileJDialog_FileJDialog_Anon_initComponents_1();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.jFileChooser1ActionPerformed_1($evt);
        }
}

class org::allbinary::gui::dialog::FileJDialog_FileJDialog_Anon_main_1 is org::allbinary::thread::ARunnable {

    submethod TWEAK() { $jci_FileJDialog_FileJDialog_Anon_main_1 or org::allbinary::gui::dialog::FileJDialog_FileJDialog_Anon_main_1.jclinit; }

    method jclinit() {
        return if $jci_FileJDialog_FileJDialog_Anon_main_1;
        $jci_FileJDialog_FileJDialog_Anon_main_1 = True;
        org::allbinary::thread::ARunnable.jclinit;
    }

    method initFields_FileJDialog_FileJDialog_Anon_main_1() {
        self;
    }
        method jinit_FileJDialog_FileJDialog_Anon_main_1_0() {
            self.jinit_ARunnable_0();
            self.initFields_FileJDialog_FileJDialog_Anon_main_1();
            self;
        }
        method run_0() {
            JR.c('org::allbinary::gui::dialog::FileJDialog').new.jinit_FileJDialog_2(JR.c('javax::swing::JFrame').new.jinit_JFrame_0(), True).setVisible_1(True);
        }
}


JR.register('org::allbinary::gui::dialog::FileJDialog', org::allbinary::gui::dialog::FileJDialog);
JR.register('org::allbinary::gui::dialog::FileJDialog_FileJDialog_Anon_initComponents_1', org::allbinary::gui::dialog::FileJDialog_FileJDialog_Anon_initComponents_1);
JR.register('org::allbinary::gui::dialog::FileJDialog_FileJDialog_Anon_main_1', org::allbinary::gui::dialog::FileJDialog_FileJDialog_Anon_main_1);

