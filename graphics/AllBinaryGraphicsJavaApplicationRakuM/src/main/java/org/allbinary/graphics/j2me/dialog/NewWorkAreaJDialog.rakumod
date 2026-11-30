# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.dialog
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JDialog;
need java::awt::event::ActionListener;
need java::awt::event::WindowAdapter;
my $jci_NewWorkAreaJDialog;
my $jci_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1;
my $jci_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1;

class org::allbinary::graphics::j2me::dialog::NewWorkAreaJDialog is javax::swing::JDialog {
    has $.jf_parent is rw = Any;
    has $.jf_dimension is rw = Any;
    has $.jf_xSizeJTextField is rw = Any;
    has $.jf_ySizeJTextField is rw = Any;
    has $.jf_nameJTextField is rw = Any;

    submethod TWEAK() { $jci_NewWorkAreaJDialog or org::allbinary::graphics::j2me::dialog::NewWorkAreaJDialog.jclinit; }

    method jclinit() {
        return if $jci_NewWorkAreaJDialog;
        $jci_NewWorkAreaJDialog = True;
        javax::swing::JDialog.jclinit;
    }

    method initFields_NewWorkAreaJDialog() {
        self;
    }
    method jinit_NewWorkAreaJDialog_4($parent is copy, $modal is copy, $dimension is copy, $newName is copy) {
        self.jinit_JDialog_2($parent, $modal);
        self.initFields_NewWorkAreaJDialog();
        {
            self.initComponents_0();
            $!jf_parent = $parent;
            $!jf_xSizeJTextField = JR.c('org::allbinary::graphics::j2me::dialog::JTextField').new.jinit_JTextField_1('12');
            $!jf_ySizeJTextField = JR.c('org::allbinary::graphics::j2me::dialog::JTextField').new.jinit_JTextField_1('12');
            $!jf_nameJTextField = JR.c('org::allbinary::graphics::j2me::dialog::JTextField').new.jinit_JTextField_1($newName);
            $!jf_dimension = $dimension;
            my $submitButton = JR.c('org::allbinary::graphics::j2me::dialog::JButton').new.jinit_JButton_1('Ok');
            $submitButton.addActionListener_1(JR.c('org::allbinary::graphics::j2me::dialog::NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1').new.jinit_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1_1(self));
            self.setSize_2(150, 100);
            self.getContentPane_0().setLayout_1(JR.c('org::allbinary::graphics::j2me::dialog::GridLayout').new.jinit_GridLayout_2(5, 2));
            self.getContentPane_0().add_1(JR.c('org::allbinary::graphics::j2me::dialog::JLabel').new.jinit_JLabel_1('Please enter'));
            self.getContentPane_0().add_1(JR.c('org::allbinary::graphics::j2me::dialog::JLabel').new.jinit_JLabel_1(' the size.'));
            self.getContentPane_0().add_1(JR.c('org::allbinary::graphics::j2me::dialog::JLabel').new.jinit_JLabel_1('Name:'));
            self.getContentPane_0().add_1($!jf_nameJTextField);
            self.getContentPane_0().add_1(JR.c('org::allbinary::graphics::j2me::dialog::JLabel').new.jinit_JLabel_1('X: '));
            self.getContentPane_0().add_1($!jf_xSizeJTextField);
            self.getContentPane_0().add_1(JR.c('org::allbinary::graphics::j2me::dialog::JLabel').new.jinit_JLabel_1('Y: '));
            self.getContentPane_0().add_1($!jf_ySizeJTextField);
            self.getContentPane_0().add_1($submitButton);
            self.show_0();
            CATCH { default {
                my $jcaughtN77232 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77232, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77232;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN77232);
                }
            } }
        }
        self;
    }
    method disposeNewDialog_0() {
        {
            my $canvasWidth = $!jf_xSizeJTextField.getText_0();
            my $canvasHeight = $!jf_ySizeJTextField.getText_0();
            my $newName = $!jf_nameJTextField.getText_0();
            if ((!($newName).defined)) {
                JR.throw(JR.c('org::allbinary::graphics::j2me::GraphicsException').new.jinit_GraphicsException_3('No Name', self, 'disposeNewDialog'));
            }
            my $workAreaJPanel = JR.c('org::allbinary::graphics::j2me::workarea::WorkAreaJPanel').new.jinit_WorkAreaJPanel_4($newName, $!jf_dimension, $canvasWidth.intValue_0(), $canvasHeight.intValue_0());
            $workAreaJPanel.setLayout_1(JR.c('org::allbinary::graphics::j2me::dialog::GridLayout').new.jinit_GridLayout_2(1, 1));
            $!jf_parent.add_1($workAreaJPanel);
            self.dispose_0();
            CATCH { default {
                my $jcaughtN78122 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78122, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78122;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN78122);
                }
            } }
        }
    }
    method initComponents_0() {
        self.addWindowListener_1(JR.c('org::allbinary::graphics::j2me::dialog::NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1').new.jinit_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1_1(self));
        self.pack_0();
    }
    method closeDialog_1($evt is copy) {
        self.setVisible_1(False);
        self.dispose_0();
    }
    method main_1($args is copy) {
        $jci_NewWorkAreaJDialog or org::allbinary::graphics::j2me::dialog::NewWorkAreaJDialog.jclinit;
        {
            JR.c('org::allbinary::graphics::j2me::dialog::NewWorkAreaJDialog').new.jinit_NewWorkAreaJDialog_4(JR.c('org::allbinary::graphics::j2me::MyFrame').new.jinit_MyFrame_0(), True, JR.c('org::allbinary::graphics::j2me::dialog::Dimension').new.jinit_Dimension_2(100, 100), 'testing').show_0();
            CATCH { default {
                my $jcaughtN78791 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78791, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78791;
                } else {
                    JR.throw($jcaughtN78791);
                }
            } }
        }
    }
}

class org::allbinary::graphics::j2me::dialog::NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1 or org::allbinary::graphics::j2me::dialog::NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1.jclinit; }

    method jclinit() {
        return if $jci_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1;
        $jci_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1 = True;
    }

    method initFields_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1() {
        self;
    }
        method jinit_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            {
                $!jf_jouter.disposeNewDialog_0();
                CATCH { default {
                    my $jcaughtN79049 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN79049, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN79049;
                    } else {
                        JR.throw($jcaughtN79049);
                    }
                } }
            }
        }
}

class org::allbinary::graphics::j2me::dialog::NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1 is java::awt::event::WindowAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1 or org::allbinary::graphics::j2me::dialog::NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1.jclinit; }

    method jclinit() {
        return if $jci_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1;
        $jci_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1 = True;
        java::awt::event::WindowAdapter.jclinit;
    }

    method initFields_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1() {
        self;
    }
        method jinit_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1_1($jouter is copy) {
            self.jinit_WindowAdapter_0();
            self.initFields_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1();
            $!jf_jouter = $jouter;
            self;
        }
        method windowClosing_1($evt is copy) {
            $!jf_jouter.closeDialog_1($evt);
        }
}


JR.register('org::allbinary::graphics::j2me::dialog::NewWorkAreaJDialog', org::allbinary::graphics::j2me::dialog::NewWorkAreaJDialog);
JR.register('org::allbinary::graphics::j2me::dialog::NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1', org::allbinary::graphics::j2me::dialog::NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1);
JR.register('org::allbinary::graphics::j2me::dialog::NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1', org::allbinary::graphics::j2me::dialog::NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1);

