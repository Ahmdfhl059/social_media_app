class UserModel {
  final String name;
  final String email;
  final String phone;
  final String uId;
  final String image;
  final String cover;
  final String bio;

  UserModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.uId,
    required this.image,
    required this.cover,
    required this.bio,
  });

  factory UserModel.initial() => UserModel(
    name: '',
    email: '',
    phone: '',
    uId: '',
    image: '',
    cover: '',
    bio: '',
  );

  factory UserModel.fromMap(Map<String,dynamic>map){
    return UserModel(
      name : map['name']??'',
      email : map['email']??'',
      phone : map['phone']??'',
      uId : map['uId']??'',
      image : map['image']??'',
      cover : map['cover']??'',
      bio : map['bio']??'',
    );
  }
  Map<String,dynamic>toMap (){
    return{
      'name' :name,
      'email' :email,
      'phone' :phone,
      'uId' :uId,
      'image' :image,
      'cover' :cover,
      'bio' :bio,
    };
  }
}
