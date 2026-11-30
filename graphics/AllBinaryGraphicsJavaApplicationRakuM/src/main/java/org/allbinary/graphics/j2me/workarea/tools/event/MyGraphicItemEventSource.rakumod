# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools.event
use v6.d;
need JR;
need java::lang::Object;
my $jci_MyGraphicItemEventSource;

class org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventSource is java::lang::Object {
    has $.jf_command is rw = Any;
    has $.jf_treeNode is rw = Any;
    has $.jf_angle is rw = 0e0;

    submethod TWEAK() { $jci_MyGraphicItemEventSource or org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventSource.jclinit; }

    method jclinit() {
        return if $jci_MyGraphicItemEventSource;
        $jci_MyGraphicItemEventSource = True;
    }

    method initFields_MyGraphicItemEventSource() {
        $!jf_angle = 0.0e0;
        self;
    }
    method jinit_MyGraphicItemEventSource_2($command is copy, $treeNode is copy) {
        self.jinit_Object_0();
        self.initFields_MyGraphicItemEventSource();
        $!jf_command = $command;
        $!jf_treeNode = $treeNode;
        self;
    }
    method jinit_MyGraphicItemEventSource_3($command is copy, $angle is copy, $treeNode is copy) {
        self.jinit_Object_0();
        self.initFields_MyGraphicItemEventSource();
        $!jf_command = $command;
        $!jf_treeNode = $treeNode;
        self.setAngle_1($angle);
        self;
    }
    method getCommand_0() {
        return $!jf_command;
    }
    method getTreeNode_0() {
        return $!jf_treeNode;
    }
    method getAngle_0() {
        return $!jf_angle;
    }
    method setAngle_1($angle is copy) {
        $!jf_angle = $angle;
    }
}


JR.register('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventSource', org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventSource);

