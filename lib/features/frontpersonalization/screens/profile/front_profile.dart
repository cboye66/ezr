import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/common/widgets/images/t_circular_image.dart';
import 'package:easyriz/common/widgets/texts/area_section_heading.dart';
import 'package:easyriz/common/widgets/texts/section_heading.dart';
import 'package:easyriz/features/frontpersonalization/screens/profile/widgets/profile_menu.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class FrontProfileScreen extends StatelessWidget {
  const FrontProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const EasyRAppBar(showBackArrow: true, title: Text('Profile'),),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            children: [
              SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    const EasyRCircularImage(image: EasyRImages.user, width: 80, height: 80,),
                    TextButton(onPressed: () {}, child: const Text('Update Profile Pic')),
                    
                  ],
                ),
              ),
      
              const SizedBox(height: EasyRSizes.spaceBtwItems / 2),
              const Divider(),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
              const EasyRAreaSectionHeading(title: 'Profile Details', showActionButton: false,),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
      
              EasyRProfileMenu(title: 'Name', value: 'Name Isme', onPressed: () {},),
              EasyRProfileMenu(title: 'Username', value: 'user-me', onPressed: () {},),
      
              const SizedBox(height: EasyRSizes.spaceBtwItems),
              const Divider(),
              const SizedBox(height: EasyRSizes.spaceBtwItems),

              const EasyRAreaSectionHeading(title: 'Personal Infos', showActionButton: false),
              const SizedBox(height: EasyRSizes.spaceBtwItems,),

              EasyRProfileMenu(title: 'User ID', value: '486w4e', onPressed: () {},),
              EasyRProfileMenu(title: 'E-mail', value: 'user-me@easyriz.com', onPressed: () {},),
              EasyRProfileMenu(title: 'Phone Number', value: '15479 695 54', onPressed: () {},),
              EasyRProfileMenu(title: 'Gender', value: 'Male', onPressed: () {},),
              EasyRProfileMenu(title: 'Date of Birth', value: '19 Oct 2002', onPressed: () {},),

              const Divider(),
              const SizedBox(height: EasyRSizes.spaceBtwSections,),

              Center(
                child: TextButton(
                  onPressed: () {},
                  child: Text('Close Account', style: Theme.of(context).textTheme.bodyLarge!.apply(color: Colors.red))
                ),
              )
            ],
          )
        ),
      ),
    );
  }
}

