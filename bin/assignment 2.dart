// Abstract Class
abstract class Animal {
  String _name; // private field

  Animal(this._name);

  String getName() => _name;

  String makeSound(); // abstract method
}

// Lion Class
class Lion extends Animal {
  int _maneSize;

  Lion(String name, int maneSize) : _maneSize = 0, super(name) {
    setManeSize(maneSize);
  }

  int getManeSize() => _maneSize;

  void setManeSize(int maneSize) {
    if (maneSize < 0) {
      throw ArgumentError("Mane size cannot be negative.");
    }
    _maneSize = maneSize;
  }

  @override
  String makeSound() => "Roar!";
}

// Elephant Class
class Elephant extends Animal {
  int _trunkLength;

  Elephant(String name, int trunkLength) : _trunkLength = 0, super(name) {
    setTrunkLength(trunkLength);
  }

  int getTrunkLength() => _trunkLength;

  void setTrunkLength(int trunkLength) {
    if (trunkLength < 0) {
      throw ArgumentError("Trunk length cannot be negative.");
    }
    _trunkLength = trunkLength;
  }

  @override
  String makeSound() => "Trumpet!";
}

// Parrot Class
class Parrot extends Animal {
  int _vocabularySize;

  Parrot(String name, int vocabularySize) : _vocabularySize = 0, super(name) {
    setVocabularySize(vocabularySize);
  }

  int getVocabularySize() => _vocabularySize;

  void setVocabularySize(int vocabularySize) {
    if (vocabularySize < 0) {
      throw ArgumentError("Vocabulary size cannot be negative.");
    }
    _vocabularySize = vocabularySize;
  }

  @override
  String makeSound() => "Squawk!";
}

// Main Function
void main() {
  List<Animal> zoo = [
    Lion("Simba", 25),
    Elephant("Dumbo", 150),
    Parrot("Polly", 50),
  ];

  for (var animal in zoo) {
    print("Name: ${animal.getName()}");

    if (animal is Lion) {
      print("Mane Size: ${animal.getManeSize()}");
    } else if (animal is Elephant) {
      print("Trunk Length: ${animal.getTrunkLength()}");
    } else if (animal is Parrot) {
      print("Vocabulary Size: ${animal.getVocabularySize()}");
    }

    print("Sound: ${animal.makeSound()}");
    print("--------------------");
  }
}
