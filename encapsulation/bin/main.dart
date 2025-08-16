//0. Visibility Modifiers: `public` vs private (`_`)
//1. Getters and Setters (Regular and Computed)
/*
class BankAccount{
  double _balance = 0.0;
  void deposit(double amount){
    _balance += amount;
  }

  void getBalance(){
    print('Current balance: $_balance');
  }
}*/
class BankAccount{
  double _balance = 0.0;
  double get balance{
    return _balance;
  }
  set balance(double value){
    if (value >= 0){
      _balance = value;
    }
  }
  String get status{
    if(_balance==0){
      return 'Empty';
    }else if(_balance<100){
      return 'Low';
    }else{
      return 'Healthy';
    }
  }
}

class Device{
  void turnOn(){}
}

class Printer extends Device{
  @override
  void turnOn(){
    print('Printer is on');
  }
}

class Monitor extends Device{
  @override
  void turnOn(){
    print('Monitor is on');
  }
}

class User{
  final Map<String,dynamic> _data = {};

  void setName(String name){
    _data['name'] = name;
  }
  
  String getName(){
    if(_data.containsKey('name')){
      return _data['name'];
    }else{
      return "Name not set";
    }
  }
}

void main() {
  /*
  print('Task 0');
  BankAccount account = BankAccount();
  account.deposit(150.0);
  account.getBalance();
  */
   print('Task 1');
  BankAccount account = BankAccount();
  account.balance = 250.0;
  print('Balance: ${account.balance}');
  print('Status: ${account.status}');

  print('Task 2');
  Device printer = Printer();
  Device monitor = Monitor();
  printer.turnOn();
  monitor.turnOn();

  print('Task 3');
  User user = User();
  print(user.getName()); // Before setting
  user.setName('Alice');
  print(user.getName());
}