# Generated Code Do Not Modify
# package org.allbinary.gui.swing.workers
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::gui::swing::workers::SwingWorker;
my $jci_JListSwingWorker;

class org::allbinary::gui::swing::workers::JListSwingWorker is org::allbinary::gui::swing::workers::SwingWorker {
    has $.jf_jList is rw = Any;
    has $.jf_listModel is rw = Any;

    submethod TWEAK() { $jci_JListSwingWorker or org::allbinary::gui::swing::workers::JListSwingWorker.jclinit; }

    method jclinit() {
        return if $jci_JListSwingWorker;
        $jci_JListSwingWorker = True;
        org::allbinary::gui::swing::workers::SwingWorker.jclinit;
    }

    method initFields_JListSwingWorker() {
        self;
    }
    method jinit_JListSwingWorker_2($jList is copy, $listModel is copy) {
        self.jinit_SwingWorker_0();
        self.initFields_JListSwingWorker();
        self.setJList_1($jList);
        self.setListModel_1($listModel);
        self;
    }
    method doInBackground_0() {
        return Any;
    }
    method done_0() {
        self.getJList_0().setModel_1(self.getListModel_0());
    }
    method getJList_0() {
        return $!jf_jList;
    }
    method setJList_1($jList is copy) {
        $!jf_jList = $jList;
    }
    method getListModel_0() {
        return $!jf_listModel;
    }
    method setListModel_1($listModel is copy) {
        $!jf_listModel = $listModel;
    }
}


JR.register('org::allbinary::gui::swing::workers::JListSwingWorker', org::allbinary::gui::swing::workers::JListSwingWorker);

