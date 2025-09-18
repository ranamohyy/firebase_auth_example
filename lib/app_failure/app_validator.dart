class AppValidator{

  String ?emailValidator(String ? value){
    if (value == null || value.isEmpty) return "enter your email";
    if (!value.contains('@') || !value.contains('.com')) return 'enter valid Email';
    return null;
}



}