class Vehicle{
  String type = 'Generic Vehicle';

  void describe(){
    print('This is a $type');
  }
}

class Car extends Vehicle{
  int wheels = 4;
}

class Employee{
  String name;
  int id;

  Employee(this.name, this.id);
}

class Manager extends Employee{
  String department;
  Manager(String name, int id, this.department): super(name, id);
}

class Animal{
  void makeSound(){
    print('Some generic animal sound');
  }
}

class Dog extends Animal{
  @override
  void makeSound(){
    super.makeSound();
    print('Woof!');
  }
}

void main(){
  print('Task 0');
  Car myCar = Car();
  print(myCar.type);
  print(myCar.wheels);
  myCar.describe();

  print('\nTask 1');
  Car c = Car();
  print('Inherited property: ${c.type}');
  print('Calling inherited method:');
  c.describe();

  print('\nTask 2');
  Manager mgr = Manager('Alice', 1001, 'HR');
  print('${mgr.name}, ID: ${mgr.id}, Dept: ${mgr.department}');

  print('\nTask 3');
  Dog myDog = Dog();
  myDog.makeSound();
}
