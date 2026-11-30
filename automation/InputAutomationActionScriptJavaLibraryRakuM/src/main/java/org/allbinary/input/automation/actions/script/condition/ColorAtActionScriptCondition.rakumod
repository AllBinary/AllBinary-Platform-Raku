# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::actions::script::condition::BasicProfileActionScriptCondition;
need org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionInterface;
my $jci_ColorAtActionScriptCondition;
my $jsf_ColorAtActionScriptCondition__NAME = 'If Color At';

class org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptCondition is org::allbinary::input::automation::actions::script::condition::BasicProfileActionScriptCondition does org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_colorAtActionScriptConditionJPanel is rw = Any;
    has $.jf_point is rw = Any;
    has $.jf_colorRangeInterface is rw = Any;

    submethod TWEAK() { $jci_ColorAtActionScriptCondition or org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptCondition.jclinit; }

    method jclinit() {
        return if $jci_ColorAtActionScriptCondition;
        $jci_ColorAtActionScriptCondition = True;
        org::allbinary::input::automation::actions::script::condition::BasicProfileActionScriptCondition.jclinit;
    }
    method jsget_NAME() is rw { $jci_ColorAtActionScriptCondition or org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptCondition.jclinit; $jsf_ColorAtActionScriptCondition__NAME }

    method initFields_ColorAtActionScriptCondition() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_colorRangeInterface = JR.c('org::allbinary::media::image::analysis::ColorRange').new.jinit_ColorRange_0();
        self;
    }
    method jinit_ColorAtActionScriptCondition_1($node is copy) {
        self.jinit_BasicProfileActionScriptCondition_2($jsf_ColorAtActionScriptCondition__NAME, $node);
        self.initFields_ColorAtActionScriptCondition();
        $!jf_point = JR.c('java::awt::Point').new.jinit_Point_2(0, 0);
        my $actionNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData').jsget_NAME, $node.getChildNodes_0());
        if ((($actionNode).defined)) {
            my $nodeList = $actionNode.getChildNodes_0();
            {
                my $index = 0;
                loop (; ($index < $nodeList.getLength_0()); JR.inc('INT', $index, 1)) {
                my $childNode = $nodeList.item_1($index);
                if (($childNode.getNodeName_0().compareTo_1(JR.c('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData').jsget_LOCATION_X) == 0)) {
                    my $locationX = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($childNode);
                    $!jf_point.jf_x = JR.c('java::lang::Integer').valueOf_1($locationX);
                } elsif (($childNode.getNodeName_0().compareTo_1(JR.c('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData').jsget_LOCATION_Y) == 0)) {
                    my $locationY = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($childNode);
                    $!jf_point.jf_y = JR.c('java::lang::Integer').valueOf_1($locationY);
                } elsif (($childNode.getNodeName_0().compareTo_1(JR.c('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData').jsget_MIN_RED) == 0)) {
                    my $string = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($childNode);
                    self.getColorRangeInterface_0().setMinRed_1(JR.c('java::lang::Integer').valueOf_1($string));
                } elsif (($childNode.getNodeName_0().compareTo_1(JR.c('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData').jsget_MAX_RED) == 0)) {
                    my $string = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($childNode);
                    self.getColorRangeInterface_0().setMaxRed_1(JR.c('java::lang::Integer').valueOf_1($string));
                } elsif (($childNode.getNodeName_0().compareTo_1(JR.c('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData').jsget_MIN_GREEN) == 0)) {
                    my $string = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($childNode);
                    self.getColorRangeInterface_0().setMinGreen_1(JR.c('java::lang::Integer').valueOf_1($string));
                } elsif (($childNode.getNodeName_0().compareTo_1(JR.c('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData').jsget_MAX_GREEN) == 0)) {
                    my $string = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($childNode);
                    self.getColorRangeInterface_0().setMaxGreen_1(JR.c('java::lang::Integer').valueOf_1($string));
                } elsif (($childNode.getNodeName_0().compareTo_1(JR.c('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData').jsget_MIN_BLUE) == 0)) {
                    my $string = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($childNode);
                    self.getColorRangeInterface_0().setMinBlue_1(JR.c('java::lang::Integer').valueOf_1($string));
                } elsif (($childNode.getNodeName_0().compareTo_1(JR.c('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData').jsget_MAX_BLUE) == 0)) {
                    my $string = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($childNode);
                    self.getColorRangeInterface_0().setMaxBlue_1(JR.c('java::lang::Integer').valueOf_1($string));
                }
            }
            }
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Color At Action Script Condition Node Null'));
        }
        self.init_0();
        self;
    }
    method jinit_ColorAtActionScriptCondition_0() {
        self.jinit_BasicProfileActionScriptCondition_1($jsf_ColorAtActionScriptCondition__NAME);
        self.initFields_ColorAtActionScriptCondition();
        $!jf_point = JR.c('java::awt::Point').new.jinit_Point_2(0, 0);
        self.init_0();
        self;
    }
    method init_0() {
        $!jf_colorAtActionScriptConditionJPanel = JR.c('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionJPanel').new.jinit_ColorAtActionScriptConditionJPanel_1(self);
    }
    method getPoint_0() {
        return $!jf_point;
    }
    method setPoint_1($point is copy) {
        $!jf_point = $point;
    }
    method showDialog_0() {
        $!jf_colorAtActionScriptConditionJPanel.getColorAtActionJDialog_0().setVisible_1(True);
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2(JR.c('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData').jsget_LOCATION_X, JR.c('java::lang::Integer').toString_1(self.getPoint_0().jf_x));
        $hashMap.put_2(JR.c('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData').jsget_LOCATION_Y, JR.c('java::lang::Integer').toString_1(self.getPoint_0().jf_y));
        $hashMap.put_2(JR.c('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData').jsget_MIN_RED, JR.c('java::lang::Integer').toString_1(self.getColorRangeInterface_0().getMinRed_0()));
        $hashMap.put_2(JR.c('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData').jsget_MAX_RED, JR.c('java::lang::Integer').toString_1(self.getColorRangeInterface_0().getMaxRed_0()));
        $hashMap.put_2(JR.c('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData').jsget_MIN_GREEN, JR.c('java::lang::Integer').toString_1(self.getColorRangeInterface_0().getMinGreen_0()));
        $hashMap.put_2(JR.c('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData').jsget_MAX_GREEN, JR.c('java::lang::Integer').toString_1(self.getColorRangeInterface_0().getMaxGreen_0()));
        $hashMap.put_2(JR.c('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData').jsget_MIN_BLUE, JR.c('java::lang::Integer').toString_1(self.getColorRangeInterface_0().getMinBlue_0()));
        $hashMap.put_2(JR.c('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData').jsget_MAX_BLUE, JR.c('java::lang::Integer').toString_1(self.getColorRangeInterface_0().getMaxBlue_0()));
        $!jf_logUtil.putF_3((JR.s('HashMap: ') ~ JR.s($hashMap.toString_0())), self, 'toHashMap()');
        return $hashMap;
    }
    method toXmlNode_1($document is copy) {
        my $node = self.org::allbinary::input::automation::actions::script::condition::BasicProfileActionScriptCondition::toXmlNode_1($document);
        $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNodeWithValueNodes_3($document, JR.c('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData').jsget_NAME, self.toHashMap_0()));
        return $node;
    }
    method shouldProcess_1($frame is copy) {
        my $capturedBufferedImageCacheable = (JR.c('org::allbinary::input::media::image::capture::CapturedBufferedImagesCacheSingleton').getInstance_0()).get_1(JR.c('java::lang::Long').valueOf_1($frame));
        my $bufferedImage = $capturedBufferedImageCacheable.getBufferedImage_0();
        my $automaticCacheInterface = JR.c('org::allbinary::graphics::color::ColorCacheFactory').getInstance_0();
        my $colorInteger = JR.c('java::lang::Integer').valueOf_1($bufferedImage.getRGB_2(self.getPoint_0().jf_x, self.getPoint_0().jf_y));
        my $colorCacheable = $automaticCacheInterface.get_1($colorInteger);
        my $color = $colorCacheable.getColor_0();
        if ($!jf_colorRangeInterface.isInRange_1($color)) {
            return self.org::allbinary::input::automation::actions::script::condition::BasicProfileActionScriptCondition::shouldProcess_1($frame);
        }
        return False;
    }
    method log_0() {
        my $message = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('getPoint(): ').append_1(self.getPoint_0().toString_0()).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE).append_1(self.getColorRangeInterface_0().toString_0()).toString_0();
        $!jf_logUtil.putF_3($message, self, 'log');
    }
    method getColorRangeInterface_0() {
        return $!jf_colorRangeInterface;
    }
    method setColorRangeInterface_1($colorRangeInterface is copy) {
        $!jf_colorRangeInterface = $colorRangeInterface;
    }
}


JR.register('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptCondition', org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptCondition);

