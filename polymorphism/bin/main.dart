class Shape{
  void draw(){
    print('Drawing a shape');
  }
}

class Circle extends Shape{
  @override
  void draw(){
    print('Drawing a circle');
  }
}

class Square extends Shape{
  @override
  void draw(){
    print('Drawing a square');
  }
} 

class Animal{
  void makeSound(){
  }
  void sleep(){
    print('Sleeping...');
  }
}

class Dog extends Animal{
  @override
  void makeSound(){
    print('Woof!');
  }
}

class Cat extends Animal{
  @override
  void makeSound(){
    print('Meow!');
  }
}

abstract class Flyable{
  void fly();
}

class Bird extends Flyable{
  @override
  void fly(){
    print('Bird is flying');
  }
}

class Plane extends Flyable{
  @override
  void fly(){
    print('Plane is flying');
  }
}

void main(){
  print('Task 0');
  Shape s = Shape();
  Circle c = Circle();
  Square sq = Square();

  s.draw();
  c.draw();
  sq.draw();

  print('\nTask 1');
  Dog d = Dog();
  Cat ct = Cat();

  d.makeSound();
  d.sleep();
  ct.makeSound();
  ct.sleep();

  print('\nTask 2');
  Flyable f1 = Bird();
  Flyable f2 = Plane();

  f1.fly();
  f2.fly();

  print('\nTask 3');
  List<Animal> pets = [Dog(), Cat()];

  for (var pet in pets) {
    print(pet.runtimeType);
    pet.makeSound();
    if (pet is Dog) {
      print("It's a dog");
    }
  }
}
