# Generated Code Do Not Modify
# package org.allbinary.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_LayerInterfaceFactory;
my $jsf_LayerInterfaceFactory__SINGLETON = Any;

class org::allbinary::layer::LayerInterfaceFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_list is rw = Any;
    has $.jf_HASHTABLE_LABEL is rw = Any;

    submethod TWEAK() { $jci_LayerInterfaceFactory or org::allbinary::layer::LayerInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_LayerInterfaceFactory;
        $jci_LayerInterfaceFactory = True;
        $jsf_LayerInterfaceFactory__SINGLETON = JR.c('org::allbinary::layer::LayerInterfaceFactory').new.jinit_LayerInterfaceFactory_0();
    }
    method jsget_SINGLETON() is rw { $jci_LayerInterfaceFactory or org::allbinary::layer::LayerInterfaceFactory.jclinit; $jsf_LayerInterfaceFactory__SINGLETON }

    method initFields_LayerInterfaceFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0();
        $!jf_HASHTABLE_LABEL = 'Hashtable: ';
        self;
    }

    method jinit_LayerInterfaceFactory_0() {
        self.jinit_Object_0();
        self.initFields_LayerInterfaceFactory();
        self;
    }
    method getInstance_0() {
        $jci_LayerInterfaceFactory or org::allbinary::layer::LayerInterfaceFactory.jclinit;
        return $jsf_LayerInterfaceFactory__SINGLETON;
    }
    method init_0() {
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
    }
    method getNexInstance_4($hashtable is copy, $x is copy, $y is copy, $z is copy) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_HASHTABLE_LABEL).append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($hashtable)).toString_0(), self, $commonStrings.jf_GET_INSTANCE);
        my $typeInteger = $hashtable.get_1(JR.c('org::allbinary::layer::Layer').jsget_ID);
        my $layerInterfaceFactoryInterface = $!jf_list.jf_objectArray[JR.i32($typeInteger.intValue_0() - 1)];
        return $layerInterfaceFactoryInterface.getNextInstance_4($hashtable, $x, $y, $z);
    }
    method add_1($layerInterfaceFactoryInterface is copy) {
        $!jf_list.add_1($layerInterfaceFactoryInterface);
    }
}


JR.register('org::allbinary::layer::LayerInterfaceFactory', org::allbinary::layer::LayerInterfaceFactory);

