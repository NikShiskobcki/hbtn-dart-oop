//0. Class Definition and Instantiation
class Animal {
  String name = '';
  void speak(){
    print('Some sound');
  }
}

// 1. Properties (Fields) and Methods (Functions)
class Person{
  String name = '';
  int age = 0;
  void introduce(){
    print('Hi, I\'m $name and I\'m $age years old.');
  }
}

//2. Constructors (Default, Named, and Optional)
class Book{
  String title = '';
  String author = '';
  Book(String title, String author){
    this.title = title;
    this.author = author;
  }
  static Book untitled(){
    return new Book('Untitled', 'Unknown');
  }
}

//3. Object Lifecycle and Initialization
class Timer{
  int seconds = 0;
  Timer({required this.seconds});

  void start(){
    print('Timer started for $seconds seconds.');
  }
}

void main() {
////0. Class Definition and Instantiation
  Animal a = Animal();
  a.name = 'Generic';
  a.speak();

  //1. Properties (Fields) and Methods (Functions)
  Person person = Person();
  person.name = 'Alice';
  person.age = 30;
  person.introduce();

  //2. Constructors (Default, Named, and Optional)
  var custom = Book('1984', 'George Orwell');
  var defaultBook = Book.untitled();
  print('${custom.title}, by ${custom.author}');
  print('${defaultBook.title}, by ${defaultBook.author}');

  //3. Object Lifecycle and Initialization
  Timer t = Timer(seconds: 10);
  t.start();
}