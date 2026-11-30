# Generated Code Do Not Modify
# package org.allbinary.game.part
use v6.d;
need JR;
need java::lang::Object;
my $jci_MakeCountedPartsSingletonArrayFactory;
my $jsf_MakeCountedPartsSingletonArrayFactory__instance = Any;

class org::allbinary::game::part::MakeCountedPartsSingletonArrayFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_list is rw = Any;

    submethod TWEAK() { $jci_MakeCountedPartsSingletonArrayFactory or org::allbinary::game::part::MakeCountedPartsSingletonArrayFactory.jclinit; }

    method jclinit() {
        return if $jci_MakeCountedPartsSingletonArrayFactory;
        $jci_MakeCountedPartsSingletonArrayFactory = True;
        $jsf_MakeCountedPartsSingletonArrayFactory__instance = JR.c('org::allbinary::game::part::MakeCountedPartsSingletonArrayFactory').new.jinit_MakeCountedPartsSingletonArrayFactory_0();
    }
    method jsget_instance() is rw { $jci_MakeCountedPartsSingletonArrayFactory or org::allbinary::game::part::MakeCountedPartsSingletonArrayFactory.jclinit; $jsf_MakeCountedPartsSingletonArrayFactory__instance }

    method initFields_MakeCountedPartsSingletonArrayFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0();
        self;
    }

    method jinit_MakeCountedPartsSingletonArrayFactory_0() {
        self.jinit_Object_0();
        self.initFields_MakeCountedPartsSingletonArrayFactory();
        self;
    }
    method getInstance_0() {
        $jci_MakeCountedPartsSingletonArrayFactory or org::allbinary::game::part::MakeCountedPartsSingletonArrayFactory.jclinit;
        return $jsf_MakeCountedPartsSingletonArrayFactory__instance;
    }
    method getUpdated_1($partInterfaceArray is copy) {
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        {
            my $index = 0;
            loop (; ($index < $partInterfaceArray.elems); JR.inc('INT', $index, 1)) {
            $!jf_list.add_1($partInterfaceArray[$index]);
        }
        }
        my $countedBasicArrayList = JR.c('org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryPool').getInstance_0().getList_0();
        my $layerInterfaceFactoryInterface = Any;
        my $size = $countedBasicArrayList.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $layerInterfaceFactoryInterface = $countedBasicArrayList.jf_objectArray[$index];
            $!jf_list.add_1(JR.c('org::allbinary::game::part::CountedLayerInterfaceFactoryPart').new.jinit_CountedLayerInterfaceFactoryPart_2(0, $layerInterfaceFactoryInterface));
        }
        }
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('Total Parts: ');
        $stringBuffer.appendint_1($!jf_list.size_0());
        $stringBuffer.append_1(' Counted: ');
        $stringBuffer.appendint_1($countedBasicArrayList.size_0());
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $commonStrings.jf_GET_INSTANCE);
        my $newPartInterfaceArray = JR.newArray($!jf_list.size_0(), Any);
        my $newSize = $newPartInterfaceArray.elems;
        {
            my $index = 0;
            loop (; ($index < $newSize); JR.inc('INT', $index, 1)) {
            $newPartInterfaceArray[$index] = $!jf_list.get_1($index);
        }
        }
        return $newPartInterfaceArray;
    }
}


JR.register('org::allbinary::game::part::MakeCountedPartsSingletonArrayFactory', org::allbinary::game::part::MakeCountedPartsSingletonArrayFactory);

