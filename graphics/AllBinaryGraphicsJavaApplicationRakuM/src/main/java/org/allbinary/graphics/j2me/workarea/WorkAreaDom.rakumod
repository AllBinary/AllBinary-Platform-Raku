# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea
use v6.d;
need JR;
need java::lang::Object;
my $jci_WorkAreaDom;
my $jsf_WorkAreaDom__WORKAREA = 'workArea';
my $jsf_WorkAreaDom__NAME = 'name';
my $jsf_WorkAreaDom__FRAMES = 'frames';

class org::allbinary::graphics::j2me::workarea::WorkAreaDom is java::lang::Object {
    has $.jf_name is rw = Any;
    has $.jf_canvasNodeList is rw = Any;

    submethod TWEAK() { $jci_WorkAreaDom or org::allbinary::graphics::j2me::workarea::WorkAreaDom.jclinit; }

    method jclinit() {
        return if $jci_WorkAreaDom;
        $jci_WorkAreaDom = True;
    }
    method jsget_WORKAREA() is rw { $jci_WorkAreaDom or org::allbinary::graphics::j2me::workarea::WorkAreaDom.jclinit; $jsf_WorkAreaDom__WORKAREA }
    method jsget_NAME() is rw { $jci_WorkAreaDom or org::allbinary::graphics::j2me::workarea::WorkAreaDom.jclinit; $jsf_WorkAreaDom__NAME }
    method jsget_FRAMES() is rw { $jci_WorkAreaDom or org::allbinary::graphics::j2me::workarea::WorkAreaDom.jclinit; $jsf_WorkAreaDom__FRAMES }

    method initFields_WorkAreaDom() {
        self;
    }
    method jinit_WorkAreaDom_1($document is copy) {
        self.jinit_Object_0();
        self.initFields_WorkAreaDom();
        my $workAreaNodeList = $document.getElementsByTagName_1($jsf_WorkAreaDom__WORKAREA);
        if ((($workAreaNodeList).defined)) {
            my $numberOfworkAreas = $workAreaNodeList.getLength_0();
            if (($numberOfworkAreas == 1)) {
                my $numberOfNodes = $workAreaNodeList.getLength_0();
                my $nameNode = JR.c('org::allbinary::dom::DomHelper').getInstance_0().searchNodeList_2($jsf_WorkAreaDom__NAME, $workAreaNodeList.item_1(0).getChildNodes_0());
                my $nameTextNode = $nameNode.getFirstChild_0();
                $!jf_name = $nameTextNode.getNodeValue_0();
            } else {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('Wrong Number of WorkAreas: ') ~ JR.str($numberOfworkAreas))));
            }
            $!jf_canvasNodeList = JR.c('org::allbinary::dom::DomHelper').getInstance_0().getChildrenWithoutTextNodes_2($jsf_WorkAreaDom__FRAMES, $workAreaNodeList.item_1(0).getChildNodes_0());
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('workArea Node Not Found'));
        }
        self;
    }
    method getName_0() {
        return $!jf_name;
    }
    method getCanvasNodes_0() {
        return $!jf_canvasNodeList;
    }
}


JR.register('org::allbinary::graphics::j2me::workarea::WorkAreaDom', org::allbinary::graphics::j2me::workarea::WorkAreaDom);

