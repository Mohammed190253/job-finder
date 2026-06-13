class registerClass{
   String email;
   String password;
   String userType;


   registerClass({
   required this.email,
   required this.password,
   required this.userType,
});


   Map<String , dynamic> toMap() {
     return {
       'email' : email,
       'password' : password,
       'userType' : userType,
     };
   }

}
