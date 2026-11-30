# Generated Code Do Not Modify
# package org.allbinary.gui.dialog
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JDialog;
need java::awt::event::ActionListener;
need org::allbinary::thread::ARunnable;
my $jci_BasicTextJDialog;
my $jci_BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1;
my $jci_BasicTextJDialog_BasicTextJDialog_Anon_main_1;

class org::allbinary::gui::dialog::BasicTextJDialog is javax::swing::JDialog {
    has $.jf_closeListenerInterface is rw = Any;
    has $.jf_jButton1 is rw = Any;
    has $.jf_textJLabel is rw = Any;

    submethod TWEAK() { $jci_BasicTextJDialog or org::allbinary::gui::dialog::BasicTextJDialog.jclinit; }

    method jclinit() {
        return if $jci_BasicTextJDialog;
        $jci_BasicTextJDialog = True;
        javax::swing::JDialog.jclinit;
    }

    method initFields_BasicTextJDialog() {
        self;
    }
    method jinit_BasicTextJDialog_3($parent is copy, $modal is copy, $text is copy) {
        self.jinit_JDialog_2($parent, $modal);
        self.initFields_BasicTextJDialog();
        self.initComponents_0();
        self.setText_1($text);
        self;
    }
    method setText_1($text is copy) {
        $!jf_textJLabel.setText_1($text);
    }
    method addCloseListener_1($closeListenerInterface is copy) {
        $!jf_closeListenerInterface = $closeListenerInterface;
    }
    method jinit_BasicTextJDialog_1($text is copy) {
        self.jinit_JDialog_0();
        self.initFields_BasicTextJDialog();
        self.initComponents_0();
        $!jf_textJLabel.setText_1($text);
        self;
    }
    method initComponents_0() {
        $!jf_jButton1 = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_textJLabel = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        self.setDefaultCloseOperation_1(JR.c('javax::swing::WindowConstants').jsget_DISPOSE_ON_CLOSE);
        $!jf_jButton1.setText_1('OK');
        $!jf_jButton1.addActionListener_1(JR.c('org::allbinary::gui::dialog::BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1').new.jinit_BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1_1(self));
        $!jf_textJLabel.setText_1('No Text Set');
        my $layout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1(self.getContentPane_0());
        self.getContentPane_0().setLayout_1($layout);
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createSequentialGroup_0().addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createSequentialGroup_0().addGap_3(80, 80, 80).addComponent_1($!jf_jButton1)).addGroup_1($layout.createSequentialGroup_0().addContainerGap_0().addComponent_4($!jf_textJLabel, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 184, JR.c('java::lang::Short').jsget_MAX_VALUE))).addContainerGap_0()));
        $layout.setVerticalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createSequentialGroup_0().addGap_3(20, 20, 20).addComponent_4($!jf_textJLabel, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 20, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addGap_3(30, 30, 30).addComponent_1($!jf_jButton1)));
        self.pack_0();
    }
    method jButton1ActionPerformed_1($evt is copy) {
        self.setVisible_1(False);
        if ((($!jf_closeListenerInterface).defined)) {
            $!jf_closeListenerInterface.onClose_0();
        }
    }
    method main_1($args is copy) {
        $jci_BasicTextJDialog or org::allbinary::gui::dialog::BasicTextJDialog.jclinit;
        JR.c('java::awt::EventQueue').invokeLater_1(JR.c('org::allbinary::gui::dialog::BasicTextJDialog_BasicTextJDialog_Anon_main_1').new.jinit_BasicTextJDialog_BasicTextJDialog_Anon_main_1_0());
    }
}

class org::allbinary::gui::dialog::BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1 or org::allbinary::gui::dialog::BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1.jclinit; }

    method jclinit() {
        return if $jci_BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1;
        $jci_BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1 = True;
    }

    method initFields_BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1() {
        self;
    }
        method jinit_BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.jButton1ActionPerformed_1($evt);
        }
}

class org::allbinary::gui::dialog::BasicTextJDialog_BasicTextJDialog_Anon_main_1 is org::allbinary::thread::ARunnable {

    submethod TWEAK() { $jci_BasicTextJDialog_BasicTextJDialog_Anon_main_1 or org::allbinary::gui::dialog::BasicTextJDialog_BasicTextJDialog_Anon_main_1.jclinit; }

    method jclinit() {
        return if $jci_BasicTextJDialog_BasicTextJDialog_Anon_main_1;
        $jci_BasicTextJDialog_BasicTextJDialog_Anon_main_1 = True;
        org::allbinary::thread::ARunnable.jclinit;
    }

    method initFields_BasicTextJDialog_BasicTextJDialog_Anon_main_1() {
        self;
    }
        method jinit_BasicTextJDialog_BasicTextJDialog_Anon_main_1_0() {
            self.jinit_ARunnable_0();
            self.initFields_BasicTextJDialog_BasicTextJDialog_Anon_main_1();
            self;
        }
        method run_0() {
            JR.c('org::allbinary::gui::dialog::BasicTextJDialog').new.jinit_BasicTextJDialog_3(JR.c('javax::swing::JFrame').new.jinit_JFrame_0(), True, 'Test').setVisible_1(True);
        }
}


JR.register('org::allbinary::gui::dialog::BasicTextJDialog', org::allbinary::gui::dialog::BasicTextJDialog);
JR.register('org::allbinary::gui::dialog::BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1', org::allbinary::gui::dialog::BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1);
JR.register('org::allbinary::gui::dialog::BasicTextJDialog_BasicTextJDialog_Anon_main_1', org::allbinary::gui::dialog::BasicTextJDialog_BasicTextJDialog_Anon_main_1);

