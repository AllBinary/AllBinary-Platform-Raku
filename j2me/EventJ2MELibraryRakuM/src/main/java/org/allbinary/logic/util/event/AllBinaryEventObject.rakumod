# Generated Code Do Not Modify
# package org.allbinary.logic.util.event
use v6.d;
need JR;
need java::lang::Object;
my $jci_AllBinaryEventObject;
my $jsf_AllBinaryEventObject__NULL_EVENT = Any;

class org::allbinary::logic::util::event::AllBinaryEventObject is java::lang::Object {
    has $.jf_source is rw = Any;

    submethod TWEAK() { $jci_AllBinaryEventObject or org::allbinary::logic::util::event::AllBinaryEventObject.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryEventObject;
        $jci_AllBinaryEventObject = True;
        $jsf_AllBinaryEventObject__NULL_EVENT = JR.c('org::allbinary::logic::util::event::AllBinaryEventObject').new.jinit_AllBinaryEventObject_1(JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT);
    }
    method jsget_NULL_EVENT() is rw { $jci_AllBinaryEventObject or org::allbinary::logic::util::event::AllBinaryEventObject.jclinit; $jsf_AllBinaryEventObject__NULL_EVENT }

    method initFields_AllBinaryEventObject() {
        self;
    }
    method jinit_AllBinaryEventObject_1($anyType is copy) {
        self.jinit_Object_0();
        self.initFields_AllBinaryEventObject();
        $!jf_source = $anyType;
        self;
    }
    method getSource_0() {
        return $!jf_source;
    }
    method setSource_1($source is copy) {
        $!jf_source = $source;
    }
}


JR.register('org::allbinary::logic::util::event::AllBinaryEventObject', org::allbinary::logic::util::event::AllBinaryEventObject);

