# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::thread::RunnableInterface;
need org::allbinary::thread::PriorityRunnable;
my $jci_WaypointPathRunnableBase;

class org::allbinary::game::layer::WaypointPathRunnableBase is java::lang::Object does org::allbinary::thread::RunnableInterface does org::allbinary::thread::PriorityRunnable {
    has $.jf_layerDistanceUtil is rw = Any;
    has $.jf_pathFindingLayer is rw = Any;
    has $.jf_targetPathFindingLayer is rw = Any;
    has $.jf_priorityP is rw = 0;
    has $.jf_runningP is rw = False;

    submethod TWEAK() { $jci_WaypointPathRunnableBase or org::allbinary::game::layer::WaypointPathRunnableBase.jclinit; }

    method jclinit() {
        return if $jci_WaypointPathRunnableBase;
        $jci_WaypointPathRunnableBase = True;
    }

    method initFields_WaypointPathRunnableBase() {
        $!jf_layerDistanceUtil = JR.c('org::allbinary::math::LayerDistanceUtil').getInstance_0();
        $!jf_pathFindingLayer = JR.c('org::allbinary::game::layer::NullPathFindingLayer').jsget_NULL_PATH_FINDING_LAYER;
        $!jf_targetPathFindingLayer = JR.c('org::allbinary::game::layer::NullPathFindingLayer').jsget_NULL_PATH_FINDING_LAYER;
        $!jf_priorityP = JR.c('java::lang::Integer').jsget_MAX_VALUE;
        self;
    }

    method jinit_WaypointPathRunnableBase_0() {
        self.jinit_Object_0();
        self.initFields_WaypointPathRunnableBase();
        self;
    }
    method isRunning_0() {
        return $!jf_runningP;
    }
    method setRunning_1($isRunning is copy) {
        $!jf_runningP = $isRunning;
    }
    method setThread_1($thread is copy) {
    }
    method setTargetLayer_1($waypointLayer is copy) {
        $!jf_targetPathFindingLayer = $waypointLayer;
        self.setPriority_0();
    }
    method setPriority_0() {
        my $pathFindingLayer = $!jf_pathFindingLayer;
        my $targetLayer = $!jf_targetPathFindingLayer;
        if ((($targetLayer).defined)) {
            my $distance = $!jf_layerDistanceUtil.getDistance_2($targetLayer, $pathFindingLayer);
            my $distanceCategory = JR.idiv($distance, 70);
            $!jf_priorityP = $distanceCategory;
        }
    }
    method getTargetLayer_0() {
        return $!jf_targetPathFindingLayer;
    }
    method setUnitLayer_1($unitLayer is copy) {
        $!jf_pathFindingLayer = $unitLayer;
    }
    method getPriority_0() {
        return $!jf_priorityP;
    }
    method isDone_0() {
        return True;
    }
    method run_0() {
    }
    method reset_0() {
    }
}


JR.register('org::allbinary::game::layer::WaypointPathRunnableBase', org::allbinary::game::layer::WaypointPathRunnableBase);

