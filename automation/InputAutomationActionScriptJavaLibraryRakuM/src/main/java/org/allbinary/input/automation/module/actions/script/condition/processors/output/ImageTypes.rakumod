# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.actions.script.condition.processors.output
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageTypes;

class org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageTypes is java::lang::Object {
    has $.jf_vector is rw = Any;

    submethod TWEAK() { $jci_ImageTypes or org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageTypes.jclinit; }

    method jclinit() {
        return if $jci_ImageTypes;
        $jci_ImageTypes = True;
    }

    method initFields_ImageTypes() {
        $!jf_vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method jinit_ImageTypes_0() {
        self.jinit_Object_0();
        self.initFields_ImageTypes();
        self;
    }
    method jinit_ImageTypes_1($node is copy) {
        self.jinit_Object_0();
        self.initFields_ImageTypes();
        my $nodeList = $node.getChildNodes_0();
        {
            my $index = 0;
            loop (; ($index < $nodeList.getLength_0()); JR.inc('INT', $index, 1)) {
            my $childNode = $nodeList.item_1($index);
            if (($childNode.getNodeName_0().compareTo_1(JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData').jsget_TYPE) == 0)) {
                my $nextImageTypeString = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($childNode);
                self.getVector_0().add_1(JR.c('org::allbinary::input::media::image::InputImageType').getInstance_1($nextImageTypeString));
            } else {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('ImageTypes Unknown Node'));
            }
        }
        }
        self;
    }
    method valueOf_1($anyType is copy) {
        $jci_ImageTypes or org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageTypes.jclinit;
        my $imageTypes = JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageTypes').new.jinit_ImageTypes_0();
        {
            my $index = 0;
            loop (; ($index < $anyType.elems); JR.inc('INT', $index, 1)) {
            my $imageType = JR.c('org::allbinary::input::media::image::InputImageType').getInstance_1($anyType[$index]);
            $imageTypes.getVector_0().add_1($imageType);
        }
        }
        return $imageTypes;
    }
    method getVector_0() {
        return $!jf_vector;
    }
    method toXmlNode_1($document is copy) {
        my $newNode = $document.createElement_1(JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData').jsget_TYPES);
        my $size = $!jf_vector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $imageType = $!jf_vector.get_1($index);
            $newNode.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createTextNode_3($document, JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData').jsget_TYPE, $imageType.getName_0()));
        }
        }
        return $newNode;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('ImageTypes: ');
        my $size = $!jf_vector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $imageType = $!jf_vector.get_1($index);
            $stringBuffer.append_1($imageType.getName_0());
            if (($index < JR.i32($size - 1))) {
                $stringBuffer.append_1(', ');
            }
        }
        }
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageTypes', org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageTypes);

