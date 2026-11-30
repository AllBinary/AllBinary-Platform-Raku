# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::resource::FeaturedResourceFactory;
my $jci_FeaturedAnimationInterfaceFactoryInterfaceFactory;
my $jsf_FeaturedAnimationInterfaceFactoryInterfaceFactory__INSTANCE = Any;

class org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory is org::allbinary::game::resource::FeaturedResourceFactory {

    submethod TWEAK() { $jci_FeaturedAnimationInterfaceFactoryInterfaceFactory or org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_FeaturedAnimationInterfaceFactoryInterfaceFactory;
        $jci_FeaturedAnimationInterfaceFactoryInterfaceFactory = True;
        org::allbinary::game::resource::FeaturedResourceFactory.jclinit;
        $jsf_FeaturedAnimationInterfaceFactoryInterfaceFactory__INSTANCE = JR.c('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory').new.jinit_FeaturedAnimationInterfaceFactoryInterfaceFactory_0();
    }
    method jsget_INSTANCE() is rw { $jci_FeaturedAnimationInterfaceFactoryInterfaceFactory or org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory.jclinit; $jsf_FeaturedAnimationInterfaceFactoryInterfaceFactory__INSTANCE }

    method initFields_FeaturedAnimationInterfaceFactoryInterfaceFactory() {
        self;
    }
    method jinit_FeaturedAnimationInterfaceFactoryInterfaceFactory_0() {
        self.jinit_FeaturedResourceFactory_0();
        self.initFields_FeaturedAnimationInterfaceFactoryInterfaceFactory();
        self;
    }
    method getInstance_0() {
        $jci_FeaturedAnimationInterfaceFactoryInterfaceFactory or org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory.jclinit;
        return $jsf_FeaturedAnimationInterfaceFactoryInterfaceFactory__INSTANCE;
    }
    method getRectangle_1($resource is copy) {
        return self.getRectangleXY_3($resource, 0, 0);
    }
    method getRectangleXY_3($resource is copy, $x is copy, $y is copy) {
        my $pointFactory = JR.c('org::allbinary::graphics::PointFactory').getInstance_0();
        my $list = self.getList_0();
        my $scale = JR.c('org::allbinary::game::configuration::GameConfigurationCentral').getInstance_0().jf_SCALE.getValue_0().intValue_0();
        my $size = self.getList_0().size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $featureInterface = $list.jf_objectArray[$index];
            if ($featureInterface.isFeature_0()) {
                my $rectangle = $featureInterface.getRectangle_1($resource);
                if ((!JR.same($rectangle, JR.c('org::allbinary::graphics::RectangleFactory').jsget_SINGLETON))) {
                    return JR.c('org::allbinary::graphics::Rectangle').new.jinit_Rectangle_3($pointFactory.createXY_2($x, $y), (JR.shr((JR.i32($rectangle.getWidth_0() * $scale)), 1)), (JR.shr((JR.i32($rectangle.getHeight_0() * $scale)), 1)));
                }
            }
        }
        }
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('No rectangle available for current feature selection or Resource: ').append_1($resource).toString_0()));
    }
    method getProcedural_1($resource is copy) {
        return self.getBasicAnimationInterfaceFactoryInstance_1($resource);
    }
    method get_1($resource is copy) {
        return self.getBasicAnimationInterfaceFactoryInstance_1($resource);
    }
    method getBasicAnimationInterfaceFactoryInstance_1($resource is copy) {
        my $list = self.getList_0();
        my $resourceTypeAvailableList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $size = self.getList_0().size_0();
        my $featureInterface = Any;
        my $animationInterfaceFactoryInterface = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $featureInterface = $list.jf_objectArray[$index];
            if ($featureInterface.isFeature_0()) {
                $resourceTypeAvailableList.add_1($featureInterface);
                $animationInterfaceFactoryInterface = $featureInterface.getBasicAnimationInterfaceFactoryInstance_1($resource);
                if ((!JR.same($animationInterfaceFactoryInterface, JR.c('org::allbinary::animation::NullAnimationFactory').jsget_NULL_NOT_FOR_USE_ANIMATION_FACTORY))) {
                    return $animationInterfaceFactoryInterface;
                }
            }
        }
        }
        if (($resourceTypeAvailableList.size_0() > 0)) {
            my $NO_ANIMATION_AVAILABLE_FROM = 'No animation available from: ';
            my $FOR_FACTORIES = ' factories: ';
            my $FOR_RESOURCE = ' for Resource: ';
            my $HAS_KEY = ' has: ';
            my $RESOURCES_LABEL = ' resources ';
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1($NO_ANIMATION_AVAILABLE_FROM);
            $stringBuffer.appendint_1($resourceTypeAvailableList.size_0());
            $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_FORWARD_SLASH);
            $stringBuffer.appendint_1($size);
            $stringBuffer.append_1($FOR_FACTORIES);
            my $size2 = $resourceTypeAvailableList.size_0();
            {
                my $index = 0;
                loop (; ($index < $size2); JR.inc('INT', $index, 1)) {
                $stringBuffer.append_1($resourceTypeAvailableList.get_1($index).toString_0());
                $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COMMA_SEP);
            }
            }
            $stringBuffer.append_1($FOR_RESOURCE);
            $stringBuffer.append_1($resource);
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE);
                $featureInterface = $list.jf_objectArray[$index];
                if ($featureInterface.isFeature_0()) {
                    $stringBuffer.append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($featureInterface));
                    $stringBuffer.append_1($HAS_KEY);
                    $stringBuffer.appendint_1($featureInterface.getHashtable_0().size_0());
                    $stringBuffer.append_1($RESOURCES_LABEL);
                }
            }
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($stringBuffer.toString_0()));
        } else {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $featureInterface = $list.jf_objectArray[$index];
                $stringBuffer.append_1($featureInterface.toString_0());
                $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
            }
            }
            my $result = $stringBuffer.toString_0();
            $stringBuffer.delete_2(0, $stringBuffer.length_0());
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($stringBuffer.append_1('No feature resource type available for Resource: ').append_1($resource).append_1(' Resource Factories Available: ').append_1($result).toString_0()));
        }
    }
}


JR.register('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory', org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory);

