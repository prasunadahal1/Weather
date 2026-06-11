import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

class Demo extends StatefulWidget {
  const Demo({super.key});

  @override
  State<Demo> createState() => DemoState();
}

class DemoState extends State<Demo> {
  List comment=[
  ];
  // final List<Map<String, dynamic>> comments = [
  //   {
  //     "postId": 1,
  //     "commentId": 1,
  //     "user": {
  //       "id": 101,
  //       "name": "John Doe",
  //       "email": "john@example.com",
  //       "address": {
  //         "city": "Kathmandu",
  //         "country": "Nepal",
  //       }
  //     },
  //     "comment": {
  //       "title": "Great Post",
  //       "body": "This article helped me a lot.",
  //       "createdAt": "2025-06-01"
  //     },
  //     "reactions": {
  //       "likes": 25,
  //       "dislikes": 2,
  //       "replies": 5
  //     },
  //     "tags": ["Flutter", "Dart", "Provider"]
  //   },
  //   {
  //     "postId": 1,
  //     "commentId": 2,
  //     "user": {
  //       "id": 102,
  //       "name": "Jane Smith",
  //       "email": "jane@example.com",
  //       "address": {
  //         "city": "Pokhara",
  //         "country": "Nepal",
  //       }
  //     },
  //     "comment": {
  //       "title": "Nice Tutorial",
  //       "body": "Can you make one for Riverpod?",
  //       "createdAt": "2025-06-02"
  //     },
  //     "reactions": {
  //       "likes": 15,
  //       "dislikes": 0,
  //       "replies": 3
  //     },
  //     "tags": ["State Management", "Flutter"]
  //   },
  //   {
  //     "postId": 2,
  //     "commentId": 3,
  //     "user": {
  //       "id": 103,
  //       "name": "Alex Brown",
  //       "email": "alex@example.com",
  //       "address": {
  //         "city": "Lalitpur",
  //         "country": "Nepal",
  //       }
  //     },
  //     "comment": {
  //       "title": "Question",
  //       "body": "How do I use nested maps in Flutter?",
  //       "createdAt": "2025-06-03"
  //     },
  //     "reactions": {
  //       "likes": 8,
  //       "dislikes": 1,
  //       "replies": 2
  //     },
  //     "tags": ["Dart", "Maps"]
  //   }
  // ];
  // List<Map<String,dynamic>> data=[
  //   {
  //     "postId": 1,
  //     "id": 1,
  //     "name": "id labore ex et quam laborum",
  //     "email": "Eliseo@gardner.biz",
  //     "body": "laudantium enim quasi est quidem magnam voluptate ipsam eos\ntempora quo necessitatibus\ndolor quam autem quasi\nreiciendis et nam sapiente accusantium"
  //   },
  //   {
  //     "postId": 1,
  //     "id": 2,
  //     "name": "quo vero reiciendis velit similique earum",
  //     "email": "Jayne_Kuhic@sydney.com",
  //     "body": "est natus enim nihil est dolore omnis voluptatem numquam\net omnis occaecati quod ullam at\nvoluptatem error expedita pariatur\nnihil sint nostrum voluptatem reiciendis et"
  //   },
  //   {
  //     "postId": 1,
  //     "id": 3,
  //     "name": "odio adipisci rerum aut animi",
  //     "email": "Nikita@garfield.biz",
  //     "body": "quia molestiae reprehenderit quasi aspernatur\naut expedita occaecati aliquam eveniet laudantium\nomnis quibusdam delectus saepe quia accusamus maiores nam est\ncum et ducimus et vero voluptates excepturi deleniti ratione"
  //   },
  //   {
  //     "postId": 1,
  //     "id": 4,
  //     "name": "alias odio sit",
  //     "email": "Lew@alysha.tv",
  //     "body": "non et atque\noccaecati deserunt quas accusantium unde odit nobis qui voluptatem\nquia voluptas consequuntur itaque dolor\net qui rerum deleniti ut occaecati"
  //   },
  //   {
  //     "postId": 1,
  //     "id": 5,
  //     "name": "vero eaque aliquid doloribus et culpa",
  //     "email": "Hayden@althea.biz",
  //     "body": "harum non quasi et ratione\ntempore iure ex voluptates in ratione\nharum architecto fugit inventore cupiditate\nvoluptates magni quo et"
  //   },
  // ];
  final List<Map<String, dynamic>> posts = [
    {
      "postId": 1,
      "author": {
        "id": 101,
        "name": "John Doe",
        "email": "john@example.com",
        "profile": {
          "avatar": "avatar1.png",
          "verified": true,
          "followers": 1250,
          "address": {
            "city": "Kathmandu",
            "country": "Nepal",
            "coordinates": {
              "lat": 27.7172,
              "lng": 85.3240,
            }
          }
        }
      },
      "post": {
        "title": "Learning Flutter",
        "body": "Flutter is amazing for cross-platform development.",
        "publishedAt": "2025-06-01",
        "tags": ["Flutter", "Dart", "Mobile"]
      },
      "stats": {
        "views": 5000,
        "likes": 450,
        "shares": 78,
        "bookmarks": 120
      },
      "attachments": [
        {
          "type": "image",
          "url": "flutter.png"
        },
        {
          "type": "pdf",
          "url": "flutter-guide.pdf"
        }
      ],
      "comments": [
        {
          "id": 1,
          "user": {
            "name": "Alice",
            "role": "Developer"
          },
          "message": "Very helpful article!",
          "likes": 10,
          "replies": [
            {
              "id": 101,
              "user": "John Doe",
              "message": "Thank you!"
            }
          ]
        },
        {
          "id": 2,
          "user": {
            "name": "Bob",
            "role": "Student"
          },
          "message": "Can you explain Provider?",
          "likes": 5,
          "replies": []
        }
      ]
    },

    {
      "postId": 2,
      "author": {
        "id": 102,
        "name": "Jane Smith",
        "email": "jane@example.com",
        "profile": {
          "avatar": "avatar2.png",
          "verified": false,
          "followers": 850,
          "address": {
            "city": "Pokhara",
            "country": "Nepal",
            "coordinates": {
              "lat": 28.2096,
              "lng": 83.9856,
            }
          }
        }
      },
      "post": {
        "title": "Provider State Management",
        "body": "Provider is one of the easiest state management solutions.",
        "publishedAt": "2025-06-02",
        "tags": ["Provider", "Flutter"]
      },
      "stats": {
        "views": 3000,
        "likes": 250,
        "shares": 40,
        "bookmarks": 90
      },
      "attachments": [
        {
          "type": "video",
          "url": "provider_tutorial.mp4"
        }
      ],
      "comments": [
        {
          "id": 3,
          "user": {
            "name": "Charlie",
            "role": "Engineer"
          },
          "message": "This saved me hours!",
          "likes": 12,
          "replies": [
            {
              "id": 102,
              "user": "Jane Smith",
              "message": "Glad it helped."
            }
          ]
        }
      ]
    },

    {
      "postId": 3,
      "author": {
        "id": 103,
        "name": "Alex Brown",
        "email": "alex@example.com",
        "profile": {
          "avatar": "avatar3.png",
          "verified": true,
          "followers": 2500,
          "address": {
            "city": "Lalitpur",
            "country": "Nepal",
            "coordinates": {
              "lat": 27.6644,
              "lng": 85.3188,
            }
          }
        }
      },
      "post": {
        "title": "Firebase Authentication",
        "body": "Learn how to authenticate users using Firebase.",
        "publishedAt": "2025-06-03",
        "tags": ["Firebase", "Authentication", "Flutter"]
      },
      "stats": {
        "views": 7800,
        "likes": 680,
        "shares": 110,
        "bookmarks": 230
      },
      "attachments": [],
      "comments": [
        {
          "id": 4,
          "user": {
            "name": "David",
            "role": "Backend Developer"
          },
          "message": "Can this work offline?",
          "likes": 4,
          "replies": [
            {
              "id": 103,
              "user": "Alex Brown",
              "message": "Authentication requires internet."
            }
          ]
        }
      ]
    },

    {
      "postId": 3,
      "author": {
        "id": 103,
        "name": "Alex Brown",
        "email": "alex@example.com",
        "profile": {
          "avatar": "avatar3.png",
          "verified": true,
          "followers": 2500,
          "address": {
            "city": "Lalitpur",
            "country": "Nepal",
            "coordinates": {
              "lat": 27.6644,
              "lng": 85.3188,
            }
          }
        }
      },
      "post": {
        "title": "Firebase Authentication",
        "body": "Learn how to authenticate users using Firebase.",
        "publishedAt": "2025-06-03",
        "tags": ["Firebase", "Authentication", "Flutter"]
      },
      "stats": {
        "views": 7800,
        "likes": 680,
        "shares": 110,
        "bookmarks": 230
      },
      "attachments": [],
      "comments": [
        {
          "id": 4,
          "user": {
            "name": "David",
            "role": "Backend Developer"
          },
          "message": "Can this work offline?",
          "likes": 4,
          "replies": [
            {
              "id": 103,
              "user": "Alex Brown",
              "message": "Authentication requires internet."
            }
          ]
        }
      ]
    },

    {
      "postId": 3,
      "author": {
        "id": 103,
        "name": "Alex Brown",
        "email": "alex@example.com",
        "profile": {
          "avatar": "avatar3.png",
          "verified": true,
          "followers": 2500,
          "address": {
            "city": "Lalitpur",
            "country": "Nepal",
            "coordinates": {
              "lat": 27.6644,
              "lng": 85.3188,
            }
          }
        }
      },
      "post": {
        "title": "Firebase Authentication",
        "body": "Learn how to authenticate users using Firebase.",
        "publishedAt": "2025-06-03",
        "tags": ["Firebase", "Authentication", "Flutter"]
      },
      "stats": {
        "views": 7800,
        "likes": 680,
        "shares": 110,
        "bookmarks": 230
      },
      "attachments": [],
      "comments": [
        {
          "id": 4,
          "user": {
            "name": "David",
            "role": "Backend Developer"
          },
          "message": "Can this work offline?",
          "likes": 4,
          "replies": [
            {
              "id": 103,
              "user": "Alex Brown",
              "message": "Authentication requires internet."
            }
          ]
        }
      ]
    },


  ];
  @override
  void initState() {
    super.initState();
    getData();
  }
 Future<void> getData() async{
   Response response= await get(Uri.parse('https://jsonplaceholder.typicode.com/comments'));
      comment= jsonDecode(response.body);
    print(comment);
//print(comment= jsonDecode(response.body).where((item)=>item['id']==1).toList());
   print('statuscode=${response.statusCode}');
   print('length=${comment.length}');
 }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: ListView.builder(
          itemCount: posts.length,
          itemBuilder:(context,index){
            return Container(
              margin: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
              padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(posts[index]['author']['id'].toString()),

                  Text(
                    posts[index]['author']['profile']['address']['city'],
                  ),

                  Text(posts[index]['author']['profile']['address']['coordinates']['lat']
                        .toString(),),

                  ...posts[index]["post"]["tags"].map<Widget>(
                        (tag) => Text(tag.toString()),
                  ),
                  //Text(posts[]),

                ],
              ),

            );
            //  return Column(
            //    children: [
            //      TextField(
            //        controller: TextEditingController(
            //          text: (comment[index]['id'].toString()),
            //        ),
            //       decoration:InputDecoration(
            //         hintText: 'id',
            //         fillColor: Colors.white,
            //         border: OutlineInputBorder(
            //           borderRadius: BorderRadius.circular(10),
            //         ),
            //       ),
            //      ),
            //      TextField(
            //        controller: TextEditingController(
            //          text: (comment[index]['name']),
            //        ),
            //        decoration:InputDecoration(
            //          hintText: 'name',
            //          fillColor: Colors.white,
            //          border: OutlineInputBorder(
            //            borderRadius: BorderRadius.circular(10),
            //          ),
            //        ),
            //      )
            //    ],
            //  );
          },
        ),
      ),
    );
  }
}
