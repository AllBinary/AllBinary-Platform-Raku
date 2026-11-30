# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.actions.script.condition.processors.output
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::module::actions::script::condition::processors::output::BasicProfileActionScriptOutput;
need org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputInterface;
my $jci_ImageActionScriptOutput;
my $jsf_ImageActionScriptOutput__NAME = 'Captures';

class org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutput is org::allbinary::input::automation::module::actions::script::condition::processors::output::BasicProfileActionScriptOutput does org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_saved is rw = False;
    has $.jf_display is rw = False;
    has $.jf_imageTypes is rw = Any;
    has $.jf_actionScriptOutputJPanel is rw = Any;

    submethod TWEAK() { $jci_ImageActionScriptOutput or org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutput.jclinit; }

    method jclinit() {
        return if $jci_ImageActionScriptOutput;
        $jci_ImageActionScriptOutput = True;
        org::allbinary::input::automation::module::actions::script::condition::processors::output::BasicProfileActionScriptOutput.jclinit;
    }
    method jsget_NAME() is rw { $jci_ImageActionScriptOutput or org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutput.jclinit; $jsf_ImageActionScriptOutput__NAME }

    method initFields_ImageActionScriptOutput() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_saved = False;
        $!jf_display = False;
        self;
    }
    method jinit_ImageActionScriptOutput_1($node is copy) {
        self.jinit_BasicProfileActionScriptOutput_2($jsf_ImageActionScriptOutput__NAME, $node);
        self.initFields_ImageActionScriptOutput();
        $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
        my $actionNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData').jsget_NAME, $node.getChildNodes_0());
        if ((($actionNode).defined)) {
            my $nodeList = $actionNode.getChildNodes_0();
            {
                my $index = 0;
                loop (; ($index < $nodeList.getLength_0()); JR.inc('INT', $index, 1)) {
                my $childNode = $nodeList.item_1($index);
                if (($childNode.getNodeName_0().compareTo_1(JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData').jsget_SAVE) == 0)) {
                    my $booleanString = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($childNode);
                    self.setSaved_1($booleanString.booleanValue_0());
                } elsif (($childNode.getNodeName_0().compareTo_1(JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData').jsget_DISPLAY) == 0)) {
                    my $booleanString = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($childNode);
                    self.setSaved_1($booleanString.booleanValue_0());
                } elsif (($childNode.getNodeName_0().compareTo_1(JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData').jsget_TYPES) == 0)) {
                    self.setImageTypes_1(JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageTypes').new.jinit_ImageTypes_1($childNode));
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Action Script Output Unknown Node'));
                }
            }
            }
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Action Script Output Node Null'));
        }
        self.setAllowsChildren_1(False);
        $!jf_actionScriptOutputJPanel = JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel').new.jinit_ImageActionScriptOutputJPanel_1(self);
        self;
    }
    method jinit_ImageActionScriptOutput_0() {
        self.jinit_BasicProfileActionScriptOutput_1($jsf_ImageActionScriptOutput__NAME);
        self.initFields_ImageActionScriptOutput();
        self.setImageTypes_1(JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageTypes').new.jinit_ImageTypes_0());
        self.setAllowsChildren_1(False);
        $!jf_actionScriptOutputJPanel = JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel').new.jinit_ImageActionScriptOutputJPanel_1(self);
        self;
    }
    method getActionScriptOutputJPanel_0() {
        return $!jf_actionScriptOutputJPanel;
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2(JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData').jsget_DISPLAY, JR.c('java::lang::Boolean').toString_1(self.isDisplay_0()));
        $hashMap.put_2(JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData').jsget_SAVE, JR.c('java::lang::Boolean').toString_1(self.isSaved_0()));
        $!jf_logUtil.putF_3((JR.s('HashMap: ') ~ JR.s($hashMap.toString_0())), self, 'toHashMap()');
        return $hashMap;
    }
    method toXmlNode_1($document is copy) {
        my $node = self.org::allbinary::input::automation::module::actions::script::condition::processors::output::BasicProfileActionScriptOutput::toXmlNode_1($document);
        my $newNode = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNodeWithValueNodes_3($document, JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData').jsget_NAME, self.toHashMap_0());
        $newNode.appendChild_1(self.getImageTypes_0().toXmlNode_1($document));
        $node.appendChild_1($newNode);
        return $node;
    }
    method process_1($frame is copy) {
        JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputProcessor').process_2(self, $frame);
    }
    method showDialog_0() {
        $!jf_actionScriptOutputJPanel.getCapturedImageActionJDialog_0().setVisible_1(True);
    }
    method isSaved_0() {
        return $!jf_saved;
    }
    method setSaved_1($saved is copy) {
        $!jf_saved = $saved;
    }
    method isDisplay_0() {
        return $!jf_display;
    }
    method setDisplay_1($display is copy) {
        $!jf_display = $display;
    }
    method future_toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(' Is Save: ');
        $stringBuffer.appendboolean_1(self.isSaved_0());
        $stringBuffer.append_1(' Is Display: ');
        $stringBuffer.appendboolean_1(self.isDisplay_0());
        $stringBuffer.append_1(' ');
        $stringBuffer.append_1(self.getImageTypes_0().toString_0());
        return $stringBuffer.toString_0();
    }
    method log_0() {
        $!jf_logUtil.putF_3(self.future_toString_0(), self, 'log');
    }
    method getImageTypes_0() {
        return $!jf_imageTypes;
    }
    method setImageTypes_1($imageTypes is copy) {
        $!jf_imageTypes = $imageTypes;
    }
}


JR.register('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutput', org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutput);

