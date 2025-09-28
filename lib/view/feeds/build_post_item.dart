import 'package:flutter/material.dart';
import 'package:social_media_app/shared/components/components.dart';
import 'package:social_media_app/shared/styles/icons_broken.dart';
import 'package:social_media_app/utils/constants.dart';

Widget buildPostItem(BuildContext context){
  return  Card(
    elevation: 5,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadiusGeometry.circular(5),
    ),

    margin: EdgeInsets.symmetric(horizontal: 8),
    child: Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 25,
                backgroundImage: AssetImage('assets/images/1.jpg'),
              ),
              SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        DefaultText(
                          text: 'Ahmad Fahal',
                          style: TextStyle(height: 1.4),
                        ),
                        SizedBox(width: 5),
                        Icon(
                          Icons.check_circle,
                          color: defaultColor,
                          size: 16,
                        ),
                      ],
                    ),
                    DefaultText(
                      text: 'January 21, 2025 at 11:00 pm',
                      style: Theme.of(context).textTheme.bodySmall!
                          .copyWith(height: 1.4, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 15),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.more_horiz, size: 16),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 15),
            child: Container(
              width: double.infinity,
              height: 1,
              color: Colors.grey[300],
            ),
          ),
          DefaultText(
            text:
            'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.',
            style: TextStyle(
              height: 1.3,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 10, top: 5),
            child: SizedBox(
              width: double.infinity,
              child: Wrap(
                children: [
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 6.0),
                    child: SizedBox(
                      height: 25,
                      child: MaterialButton(
                        onPressed: () {},
                        minWidth: 1,
                        padding: EdgeInsets.zero,
                        child: DefaultText(
                          text: '#software',
                          style: TextStyle(
                            color: defaultColor,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            height: 140.0,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              image: DecorationImage(
                image: AssetImage('assets/images/1.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5.0),
            child: Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: (){},
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: Row(
                        children: [
                          Icon(IconlyBroken.heart, size: 18, color: Colors.red),
                          SizedBox(width: 5),
                          DefaultText(
                            text: '1200',
                            style: Theme.of(context).textTheme.bodySmall!
                                .copyWith( color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: InkWell(
                    onTap: (){},
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Icon(IconlyBroken.chat, size: 18, color: Colors.amber),
                          SizedBox(width: 5),
                          DefaultText(
                            text: '1200 comments',
                            style: Theme.of(context).textTheme.bodySmall!
                                .copyWith( color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 10.0),
            child: Container(
              width: double.infinity,
              height: 1,
              color: Colors.grey[300],
            ),
          ),
          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: (){},
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 18,
                        backgroundImage: AssetImage('assets/images/1.jpg'),
                      ),
                      SizedBox(width: 15),
                      DefaultText(
                        text: 'write a comment ...',
                        style: Theme.of(context).textTheme.bodySmall!
                            .copyWith( color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ),
              InkWell(
                onTap: (){},
                child: Row(
                  children: [
                    Icon(IconlyBroken.heart, size: 18, color: Colors.red),
                    SizedBox(width: 5),
                    DefaultText(
                      text: 'Like',
                      style: Theme.of(context).textTheme.bodySmall!
                          .copyWith( color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}