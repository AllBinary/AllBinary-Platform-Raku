# Generated Code Do Not Modify
# package org.allbinary.logic.communication.java.vm.stats
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::java::vm::stats::JvmStatisticsMapping;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_JvmStatisticsView;

class org::allbinary::logic::communication::java::vm::stats::JvmStatisticsView is org::allbinary::logic::communication::java::vm::stats::JvmStatisticsMapping does org::allbinary::data::tree::dom::DomNodeInterface {

    submethod TWEAK() { $jci_JvmStatisticsView or org::allbinary::logic::communication::java::vm::stats::JvmStatisticsView.jclinit; }

    method jclinit() {
        return if $jci_JvmStatisticsView;
        $jci_JvmStatisticsView = True;
        org::allbinary::logic::communication::java::vm::stats::JvmStatisticsMapping.jclinit;
    }

    method initFields_JvmStatisticsView() {
        self;
    }
    method jinit_JvmStatisticsView_0() {
        self.jinit_JvmStatisticsMapping_0();
        self.initFields_JvmStatisticsView();
        self;
    }
    method toXmlNode_1($document is copy) {
        my $hashMap = self.toHashMap_0();
        my $node = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::logic::communication::java::vm::stats::JvmStatisticsData').jsget_NAME, $hashMap);
        return $node;
    }
}


JR.register('org::allbinary::logic::communication::java::vm::stats::JvmStatisticsView', org::allbinary::logic::communication::java::vm::stats::JvmStatisticsView);

