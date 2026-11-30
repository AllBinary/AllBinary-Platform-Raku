# Generated Code Do Not Modify
# package org.allbinary.game.resource
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::resource::FeaturedResourceFactory;
my $jci_FeaturedResourceRelativeRelationshipFactory;
my $jsf_FeaturedResourceRelativeRelationshipFactory__INSTANCE = Any;

class org::allbinary::game::resource::FeaturedResourceRelativeRelationshipFactory is org::allbinary::game::resource::FeaturedResourceFactory {
    has $.jf_basicArrayListUtil is rw = Any;

    submethod TWEAK() { $jci_FeaturedResourceRelativeRelationshipFactory or org::allbinary::game::resource::FeaturedResourceRelativeRelationshipFactory.jclinit; }

    method jclinit() {
        return if $jci_FeaturedResourceRelativeRelationshipFactory;
        $jci_FeaturedResourceRelativeRelationshipFactory = True;
        org::allbinary::game::resource::FeaturedResourceFactory.jclinit;
        $jsf_FeaturedResourceRelativeRelationshipFactory__INSTANCE = JR.c('org::allbinary::game::resource::FeaturedResourceRelativeRelationshipFactory').new.jinit_FeaturedResourceRelativeRelationshipFactory_0();
    }
    method jsget_INSTANCE() is rw { $jci_FeaturedResourceRelativeRelationshipFactory or org::allbinary::game::resource::FeaturedResourceRelativeRelationshipFactory.jclinit; $jsf_FeaturedResourceRelativeRelationshipFactory__INSTANCE }

    method initFields_FeaturedResourceRelativeRelationshipFactory() {
        $!jf_basicArrayListUtil = JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0();
        self;
    }
    method jinit_FeaturedResourceRelativeRelationshipFactory_0() {
        self.jinit_FeaturedResourceFactory_0();
        self.initFields_FeaturedResourceRelativeRelationshipFactory();
        self;
    }
    method getInstance_0() {
        $jci_FeaturedResourceRelativeRelationshipFactory or org::allbinary::game::resource::FeaturedResourceRelativeRelationshipFactory.jclinit;
        return $jsf_FeaturedResourceRelativeRelationshipFactory__INSTANCE;
    }
    method getRelativeRelationshipList_2($resource is copy, $layer is copy) {
        my $featureReleaseList = self.getList_0();
        my $size = self.getList_0().size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $featureInterface = $featureReleaseList.jf_objectArray[$index];
            if ($featureInterface.isFeature_0()) {
                my $list = $featureInterface.getResourceRelativeRelationshipList_1($resource);
                if ((!JR.same($list, $!jf_basicArrayListUtil.getImmutableInstance_0()))) {
                    return self.duplicate_2($list, $layer);
                }
            }
        }
        }
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Not available for current feature selection or Resource: ').append_1($resource).toString_0()));
    }
    method duplicate_2($list is copy, $layer is copy) {
        my $pointFactory = JR.c('org::allbinary::graphics::PointFactory').getInstance_0();
        my $newList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $size = $list.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $relativeRelationship = $list.jf_objectArray[$index];
            $newList.add_1(JR.c('org::allbinary::layer::relationship::RelativeLayerRelationship').new.jinit_RelativeLayerRelationship_3($layer, $pointFactory.createXY_2($relativeRelationship.getX_0(), $relativeRelationship.getY_0()), JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0()));
        }
        }
        return $newList;
    }
}


JR.register('org::allbinary::game::resource::FeaturedResourceRelativeRelationshipFactory', org::allbinary::game::resource::FeaturedResourceRelativeRelationshipFactory);

