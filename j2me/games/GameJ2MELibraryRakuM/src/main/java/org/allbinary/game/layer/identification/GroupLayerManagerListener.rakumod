# Generated Code Do Not Modify
# package org.allbinary.game.layer.identification
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::event::LayerManagerEventListener;
my $jci_GroupLayerManagerListener;
my $jsf_GroupLayerManagerListener__SINGLETON = Any;

class org::allbinary::game::layer::identification::GroupLayerManagerListener is org::allbinary::layer::event::LayerManagerEventListener {
    has $.jf_logUtil is rw = Any;
    has $.jf_list is rw = Any;

    submethod TWEAK() { $jci_GroupLayerManagerListener or org::allbinary::game::layer::identification::GroupLayerManagerListener.jclinit; }

    method jclinit() {
        return if $jci_GroupLayerManagerListener;
        $jci_GroupLayerManagerListener = True;
        org::allbinary::layer::event::LayerManagerEventListener.jclinit;
        $jsf_GroupLayerManagerListener__SINGLETON = JR.c('org::allbinary::game::layer::identification::GroupLayerManagerListener').new.jinit_GroupLayerManagerListener_0();
    }
    method jsget_SINGLETON() is rw { $jci_GroupLayerManagerListener or org::allbinary::game::layer::identification::GroupLayerManagerListener.jclinit; $jsf_GroupLayerManagerListener__SINGLETON }

    method initFields_GroupLayerManagerListener() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method getInstance_0() {
        $jci_GroupLayerManagerListener or org::allbinary::game::layer::identification::GroupLayerManagerListener.jclinit;
        return $jsf_GroupLayerManagerListener__SINGLETON;
    }
    method jinit_GroupLayerManagerListener_0() {
        self.jinit_LayerManagerEventListener_0();
        self.initFields_GroupLayerManagerListener();
        JR.c('org::allbinary::layer::event::LayerManagerEventHandler').getInstance_0().addListener_1(self);
        self;
    }
    method clear_0() {
        my $groupList = Any;
        my $size = $!jf_list.size_0();
        {
            my $index = JR.i32($size - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $groupList = $!jf_list.jf_objectArray[$index];
            $groupList.clear_0();
        }
        }
    }
    method getGroupSizeFromInterface_1($groupInterfaceCompositeInterface is copy) {
        my $groupInterfaceArray = $groupInterfaceCompositeInterface.getGroupInterface_0();
        return self.getGroupSize_1($groupInterfaceArray[0]);
    }
    method getGroupSize_1($groupInterface is copy) {
        my $id = $groupInterface.getGroupId_0();
        return self.getGroupSizeById_1($id);
    }
    method getList_1($groupInterface is copy) {
        my $id = $groupInterface.getGroupId_0();
        return self.getListById_1($id);
    }
    method getListById_1($groupId is copy) {
        my $groupList = $!jf_list.jf_objectArray[$groupId];
        return $groupList;
    }
    method getGroupSizeById_1($groupId is copy) {
        my $groupList = $!jf_list.jf_objectArray[$groupId];
        my $size = $groupList.size_0();
        return $size;
    }
    method areAllOtherGroupsEmpty_1($groupInterface is copy) {
        my $id = $groupInterface.getGroupId_0();
        my $size = $!jf_list.size_0();
        {
            my $index = JR.i32($size - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            if (($id != $index)) {
                my $groupSize = self.getGroupSizeById_1($index);
                if (($groupSize != 0)) {
                    $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Group Size: ').appendint_1($groupSize).toString_0(), self, 'areAllOtherGroupsEmpty');
                    return False;
                }
            }
        }
        }
        return True;
    }
    method isIdInList_2($id is copy, $excludeGroupList is copy) {
        my $size = $excludeGroupList.size_0();
        my $groupInterfaceArray = Any;
        my $groupInterface = Any;
        my $groupId = 0;
        {
            my $index = JR.i32($size - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $groupInterfaceArray = $excludeGroupList.jf_objectArray[$index];
            my $size2 = $groupInterfaceArray.elems;
            {
                my $index2 = 0;
                loop (; ($index2 < $size2); JR.inc('INT', $index2, 1)) {
                $groupInterface = $groupInterfaceArray[$index2];
                $groupId = $groupInterface.getGroupId_0();
                if (($groupId == $id)) {
                    return True;
                }
            }
            }
        }
        }
        return False;
    }
    method areAllOtherGroupsLessThan_2($excludeGroupList is copy, $maxSize is copy) {
        my $size = $!jf_list.size_0();
        {
            my $index = JR.i32($size - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            if ((!self.isIdInList_2($index, $excludeGroupList))) {
                my $groupSize = self.getGroupSizeById_1($index);
                if (($groupSize >= $maxSize)) {
                    return False;
                }
            }
        }
        }
        return True;
    }
    method init_1($total is copy) {
        while (($!jf_list.size_0() <= JR.i32($total + 1))) {
            $!jf_list.add_1(JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0());
        }
    }
    method onEvent_1($eventObject is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method onCreateLayerManagerEvent_1($layerManagerEvent is copy) {
        my $layerInterface = $layerManagerEvent.getLayerInterface_0();
        my $groupInterfaceArray = $layerInterface.getGroupInterface_0();
        my $size = $groupInterfaceArray.elems;
        my $id = 0;
        my $groupList = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $id = $groupInterfaceArray[$index].getGroupId_0();
            $groupList = $!jf_list.jf_objectArray[$id];
            if ((!($groupList).defined)) {
                $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('id: ').appendint_1($id).toString_0(), self, 'onCreateLayerManagerEvent');
            }
            if ((!$groupList.contains_1($layerInterface))) {
                $groupList.add_1($layerInterface);
            } else {
            }
        }
        }
    }
    method onDeleteLayerManagerEvent_1($layerManagerEvent is copy) {
        my $layerInterface = $layerManagerEvent.getLayerInterface_0();
        my $groupInterfaceArray = $layerInterface.getGroupInterface_0();
        my $size = $groupInterfaceArray.elems;
        my $id = 0;
        my $groupList = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $id = $groupInterfaceArray[$index].getGroupId_0();
            $groupList = $!jf_list.jf_objectArray[$id];
            $groupList.remove_1($layerInterface);
        }
        }
    }
    method log_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $GROUP = 'Group: ';
        my $SPACE = JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE;
        my $TOTAL_LABEL = JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_TOTAL_LABEL;
        my $size = $!jf_list.size_0();
        {
            my $index = JR.i32($size - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $groupList = $!jf_list.jf_objectArray[$index];
            $stringBuffer.append_1($GROUP);
            $stringBuffer.appendint_1($index);
            $stringBuffer.append_1($SPACE);
            $stringBuffer.append_1($TOTAL_LABEL);
            $stringBuffer.appendint_1($groupList.size_0());
            $stringBuffer.append_1($SPACE);
        }
        }
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'log');
    }
}


JR.register('org::allbinary::game::layer::identification::GroupLayerManagerListener', org::allbinary::game::layer::identification::GroupLayerManagerListener);

