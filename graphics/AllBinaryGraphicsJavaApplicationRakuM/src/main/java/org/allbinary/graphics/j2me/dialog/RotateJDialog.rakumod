# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.dialog
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JDialog;
need java::awt::event::ActionListener;
need java::awt::event::WindowAdapter;
need org::allbinary::thread::ARunnable;
my $jci_RotateJDialog;
my $jci_RotateJDialog_RotateJDialog_Anon_initComponents_1;
my $jci_RotateJDialog_RotateJDialog_Anon_main_1;
my $jci_RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1;

class org::allbinary::graphics::j2me::dialog::RotateJDialog is javax::swing::JDialog {
    has $.jf_logUtil is rw = Any;
    has $.jf_hashMap is rw = Any;
    has $.jf_angleIncrementJTextField is rw = Any;
    has $.jf_jButton1 is rw = Any;
    has $.jf_jLabel1 is rw = Any;
    has $.jf_jLabel2 is rw = Any;
    has $.jf_jPanel1 is rw = Any;
    has $.jf_totalRotationJTextField is rw = Any;

    submethod TWEAK() { $jci_RotateJDialog or org::allbinary::graphics::j2me::dialog::RotateJDialog.jclinit; }

    method jclinit() {
        return if $jci_RotateJDialog;
        $jci_RotateJDialog = True;
        javax::swing::JDialog.jclinit;
    }

    method initFields_RotateJDialog() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        self;
    }
    method jinit_RotateJDialog_2($parent is copy, $modal is copy) {
        self.jinit_JDialog_2($parent, $modal);
        self.initFields_RotateJDialog();
        self.initComponents_0();
        self;
    }
    method initComponents_0() {
        $!jf_angleIncrementJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_jLabel1 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_totalRotationJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_jLabel2 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_jPanel1 = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $!jf_jButton1 = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        self.setDefaultCloseOperation_1(JR.c('javax::swing::WindowConstants').jsget_DISPOSE_ON_CLOSE);
        $!jf_angleIncrementJTextField.setText_1('36');
        $!jf_jLabel1.setText_1('Angle Increment:');
        $!jf_totalRotationJTextField.setText_1('360');
        $!jf_jLabel2.setText_1('Total Angular Rotation:');
        $!jf_jButton1.setText_1('OK');
        $!jf_jButton1.addActionListener_1(JR.c('org::allbinary::graphics::j2me::dialog::RotateJDialog_RotateJDialog_Anon_initComponents_1').new.jinit_RotateJDialog_RotateJDialog_Anon_initComponents_1_1(self));
        my $jPanel1Layout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1($!jf_jPanel1);
        $!jf_jPanel1.setLayout_1($jPanel1Layout);
        $jPanel1Layout.setHorizontalGroup_1($jPanel1Layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($jPanel1Layout.createSequentialGroup_0().addGap_3(62, 62, 62).addComponent_1($!jf_jButton1).addContainerGap_2(62, JR.c('java::lang::Short').jsget_MAX_VALUE)));
        $jPanel1Layout.setVerticalGroup_1($jPanel1Layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addComponent_1($!jf_jButton1));
        my $layout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1(self.getContentPane_0());
        self.getContentPane_0().setLayout_1($layout);
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createSequentialGroup_0().addContainerGap_0().addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING).addComponent_1($!jf_jLabel1).addComponent_1($!jf_jLabel2)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_UNRELATED).addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addComponent_5($!jf_totalRotationJTextField, JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 31, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_5($!jf_angleIncrementJTextField, JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 31, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)).addContainerGap_0()).addComponent_5($!jf_jPanel1, JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE));
        $layout.setVerticalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createSequentialGroup_0().addContainerGap_0().addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_4($!jf_angleIncrementJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addComponent_1($!jf_jLabel1)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_4($!jf_totalRotationJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addComponent_1($!jf_jLabel2)).addPreferredGap_3(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED, 16, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_4($!jf_jPanel1, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addContainerGap_0()));
        self.pack_0();
    }
    method jButton1ActionPerformed_1($evt is copy) {
        {
            $!jf_hashMap.put_2(JR.c('java::lang::Integer').valueOf_1(0), JR.c('java::lang::Integer').valueOf_1($!jf_angleIncrementJTextField.getText_0()));
            $!jf_hashMap.put_2(JR.c('java::lang::Integer').valueOf_1(1), JR.c('java::lang::Integer').valueOf_1($!jf_totalRotationJTextField.getText_0()));
            (self.getParent_0()).onHashMap_1($!jf_hashMap);
            self.setVisible_1(False);
            CATCH { default {
                my $jcaughtN78986 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78986, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78986;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.putF_3($commonStrings.jf_EXCEPTION, self, 'jButton1ActionPerformed');
                } else {
                    JR.throw($jcaughtN78986);
                }
            } }
        }
    }
    method main_1($args is copy) {
        $jci_RotateJDialog or org::allbinary::graphics::j2me::dialog::RotateJDialog.jclinit;
        JR.c('java::awt::EventQueue').invokeLater_1(JR.c('org::allbinary::graphics::j2me::dialog::RotateJDialog_RotateJDialog_Anon_main_1').new.jinit_RotateJDialog_RotateJDialog_Anon_main_1_0());
    }
}

class org::allbinary::graphics::j2me::dialog::RotateJDialog_RotateJDialog_Anon_initComponents_1 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_RotateJDialog_RotateJDialog_Anon_initComponents_1 or org::allbinary::graphics::j2me::dialog::RotateJDialog_RotateJDialog_Anon_initComponents_1.jclinit; }

    method jclinit() {
        return if $jci_RotateJDialog_RotateJDialog_Anon_initComponents_1;
        $jci_RotateJDialog_RotateJDialog_Anon_initComponents_1 = True;
    }

    method initFields_RotateJDialog_RotateJDialog_Anon_initComponents_1() {
        self;
    }
        method jinit_RotateJDialog_RotateJDialog_Anon_initComponents_1_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_RotateJDialog_RotateJDialog_Anon_initComponents_1();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.jButton1ActionPerformed_1($evt);
        }
}

class org::allbinary::graphics::j2me::dialog::RotateJDialog_RotateJDialog_Anon_main_1 is org::allbinary::thread::ARunnable {

    submethod TWEAK() { $jci_RotateJDialog_RotateJDialog_Anon_main_1 or org::allbinary::graphics::j2me::dialog::RotateJDialog_RotateJDialog_Anon_main_1.jclinit; }

    method jclinit() {
        return if $jci_RotateJDialog_RotateJDialog_Anon_main_1;
        $jci_RotateJDialog_RotateJDialog_Anon_main_1 = True;
        org::allbinary::thread::ARunnable.jclinit;
    }

    method initFields_RotateJDialog_RotateJDialog_Anon_main_1() {
        self;
    }
        method jinit_RotateJDialog_RotateJDialog_Anon_main_1_0() {
            self.jinit_ARunnable_0();
            self.initFields_RotateJDialog_RotateJDialog_Anon_main_1();
            self;
        }
        method run_0() {
            my $dialog = JR.c('org::allbinary::graphics::j2me::dialog::RotateJDialog').new.jinit_RotateJDialog_2(JR.c('javax::swing::JFrame').new.jinit_JFrame_0(), True);
            $dialog.addWindowListener_1(JR.c('org::allbinary::graphics::j2me::dialog::RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1').new.jinit_RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1_0());
            $dialog.setVisible_1(True);
        }
}

class org::allbinary::graphics::j2me::dialog::RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1 is java::awt::event::WindowAdapter {

    submethod TWEAK() { $jci_RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1 or org::allbinary::graphics::j2me::dialog::RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1.jclinit; }

    method jclinit() {
        return if $jci_RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1;
        $jci_RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1 = True;
        java::awt::event::WindowAdapter.jclinit;
    }

    method initFields_RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1() {
        self;
    }
            method jinit_RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1_0() {
                self.jinit_WindowAdapter_0();
                self.initFields_RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1();
                self;
            }
            method windowClosing_1($e is copy) {
                JR.c('java::lang::System').exit_1(0);
            }
}


JR.register('org::allbinary::graphics::j2me::dialog::RotateJDialog', org::allbinary::graphics::j2me::dialog::RotateJDialog);
JR.register('org::allbinary::graphics::j2me::dialog::RotateJDialog_RotateJDialog_Anon_initComponents_1', org::allbinary::graphics::j2me::dialog::RotateJDialog_RotateJDialog_Anon_initComponents_1);
JR.register('org::allbinary::graphics::j2me::dialog::RotateJDialog_RotateJDialog_Anon_main_1', org::allbinary::graphics::j2me::dialog::RotateJDialog_RotateJDialog_Anon_main_1);
JR.register('org::allbinary::graphics::j2me::dialog::RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1', org::allbinary::graphics::j2me::dialog::RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1);

