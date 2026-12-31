---
izvirnik: c22c6a9974f8
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

An online shop has ordinary and discounted products. A discounted one is $20\,\%$ cheaper. Before you read on, guess what the last line prints.

```java
class Product {
  double base;
  Product(double o) { base = o; }
  double price() { return base; }
}
class Discounted extends Product {
  Discounted(double o) { super(o); }
  double price() {
    return 0.8 * base;
  }
}

Product i = new Discounted(100);
System.out.println(i.price());
```

The variable `i` has type `Product`, so you would expect `100.0`. The program prints `80.0`. Java does not ask what type the *variable* has, but what the *object* it points to is. This is called **polymorphism**. Thanks to it the shop can keep all its products in a single array `Product[]` and add up the basket in one and the same loop, although each kind of product calculates its price in its own way.

You already know classes, objects, constructors and methods. Now we will link them into a **hierarchy**.

## Razlaga

**1. Class versus subclass.** So far every class stood on its own: fields, a constructor, methods. With **inheritance** a new class does not start from nothing but from an existing one.

**Definition.** With `class B extends A`, `B` is a **subclass** (derived class) and `A` is the **superclass** of `B`. `B` inherits the fields and methods of class `A`, except the private ones (`private`): these are present in the object, but `B` does not see them, and according to the Java specification they are not inherited. `B` can add new members or override inherited methods. Java allows exactly one direct superclass; every class without `extends` inherits from `Object`.

Inheritance describes an **“is a”** relationship: a discounted product *is a* product. If the relationship is not “is a” (a basket *has* products), we use a field, not inheritance.

Differences from an ordinary class:

- **Constructors are not inherited.** The first statement in the constructor of a subclass is `super(...)`, a call to the constructor of the superclass. If we do not write it, Java inserts `super()` without arguments; if the superclass has no such constructor, the program does not compile.
- **The order in `new B(...)`:** all the fields get default values ($0$, `false`, `null`); then the constructor of the superclass is executed; only after returning from `super(...)` are the field initialisations of the subclass executed (`double x = 0.02;`), and finally the rest of the constructor of `B`.
- **`super.method()`** calls the version from the superclass, even if the subclass changes it.
- **`protected`** access allows use in subclasses (and in the same package).

**2. Overriding methods.**

**Definition.** A subclass **overrides** a method of the superclass if it defines a method with **the same name and the same parameter types**. The return type must be the same or a subtype, and the access must not be narrower (we cannot make a public method private). A method that is `private`, `static` or `final` in the superclass cannot be overridden. The annotation `@Override` tells the compiler to check whether we really are overriding.

Let us compare overriding with **overloading**, which you already know: the same names, but **different** types or a different number of parameters.

- **Overloading:** different parameters; the version is chosen by the compiler from the static types.
- **Overriding:** the same parameters; the version is chosen at run time from the dynamic type of the object.

**3. Static and dynamic type.** In `Product i = new Discounted(100);` the **static type** of the variable is `Product` (written in the code and known to the compiler), while the **dynamic type** of the object is `Discounted` (it arises at run time). Assigning a subclass to a superclass variable is always allowed (*upcasting*).

**Rule (dynamic binding).** The call `x.m(arguments)` is carried out in two steps:

1. in the class of the *static* type of `x`, the **compiler** finds a method `m` that matches the static types of the arguments, and remembers its **signature** (name and parameter types); if there is none, there is a compile-time error;
2. **at run time** the version with this signature that is closest to the *dynamic* type of `x` is executed (if the subclass overrides it, the subclass's version).

Fields and static methods are not bound dynamically: for them the static type counts.

:::premisli
The class `Discounted` adds a method `double saving()`. Does `i.saving()` compile for `Product i = new Discounted(100)`? Why?
---
No. The compiler looks for the method in the static type `Product`, which does not have it. A downcast helps: `((Discounted) i).saving()`.
:::

**4. Downcasting.** `(Discounted) i` promises the compiler that `i` points to a `Discounted`. If the promise does not hold at run time, Java throws a `ClassCastException`. The safe way: first check with `if (i instanceof Discounted)`.

**5. Abstract classes.** Sometimes a superclass cannot work out a method that all its subclasses must have. What is the return on “an investment in general”? It depends on the kind.

**Definition.** An **abstract method** has a header without a body, `abstract double gain(int years);`. A class with at least one abstract method must be **abstract** (`abstract class`). We cannot instantiate an abstract class (`new Investment()` is an error), but it can have fields, constructors and ordinary methods. A subclass that is not abstract must override all the abstract methods.

**6. Interfaces.**

**Definition.** An **interface** (`interface`) lists the methods that a class must have if it **implements** the interface (`class C implements I`). The methods of an interface are public and abstract, except those marked `default` (they have a body) or `static`; since Java 9 private helper methods with a body are also allowed. An interface has no constructors and no object fields (only constants). A class can implement **several** interfaces, but it inherits from only one class.

Which one when? An abstract class when the subclasses share state and part of the code (all investments have an `amount`). An interface when we give a common ability to unrelated classes (goods and a service are both taxable, but they are not the same kind of thing).

:::premisli
Why does Java allow you to implement several interfaces but inherit from only one class?
---
Two classes with a field or method of the same name would give ambiguous state and code (which `amount`?). An interface has no state, and abstract methods do not quarrel: the class writes them once. With two identical `default` methods the class has to resolve the conflict itself by overriding.
:::

## Rešeni primeri

### Example 1 (easier)

What does the program print?

```java
class Account {
  String description() { return "account"; }
}
class SavingsAccount extends Account {
  @Override
  String description() {
    return "savings " + super.description();
  }
}

Account r = new SavingsAccount();
System.out.println(r.description());
```

**Podatki:** the class `Account` with the method `description()`, the subclass `SavingsAccount`, which overrides it and calls `super.description()`; a variable of type `Account` points to a `SavingsAccount` object
**Iščemo:** the output of the program

:::formula
Dynamic binding: the version that matches the dynamic type is executed; `super.m()` calls the superclass version.
:::

**Rešitev:**

1. The compiler finds `description()` in `Account`; the call compiles.
2. The dynamic type is `SavingsAccount`, which overrides `description()`, so its version is executed.
3. `super.description()` returns `"account"`, and the method returns `"savings account"`.
4. Answer: the program prints `savings account`.

### Example 2

The abstract class `Investment` has the field `amount` and the abstract method `gain(int years)`. `Savings` earns compound interest, `Bond` pays the same coupon every year. What is the total return of a portfolio after $5$ years if it has €$10\,000$ in savings at $3\,\%$ and €$5000$ in a bond with a coupon of $4\,\%$?

```java
abstract class Investment {
  double amount, p;
  Investment(double z, double p) {
    amount = z; this.p = p;
  }
  abstract double gain(int years);
}
class Savings extends Investment {
  Savings(double z, double p) {
    super(z, p);
  }
  double gain(int years) {
    return amount
      * (Math.pow(1 + p, years) - 1);
  }
}
class Bond extends Investment {
  Bond(double z, double p) {
    super(z, p);
  }
  double gain(int years) {
    return amount * p * years;
  }
}

Investment[] portfolio = {
  new Savings(10000, 0.03),
  new Bond(5000, 0.04)
};
double total = 0;
for (Investment n : portfolio)
  total += n.gain(5);
```

**Podatki:** savings $Z_1 = 10\,000$ €, $p_1 = 0.03$; bond $Z_2 = 5000$ €, $p_2 = 0.04$; $n = 5$ years
**Iščemo:** the value of `total`

:::formula
Savings: $D_1 = Z_1\big((1 + p_1)^n - 1\big)$; bond: $D_2 = Z_2\,p_2\,n$; the loop calls the `gain` of the dynamic type of each element.
:::

**Rešitev:**

1. In the loop the static type of `n` is always `Investment`; `gain` exists (as an abstract method), so the call compiles.
2. The first element is a `Savings`: $D_1 = 10\,000 \cdot (1.03^5 - 1) \approx 1592.74$ euros.
3. The second element is a `Bond`: $D_2 = 5000 \cdot 0.04 \cdot 5 = 1000$ euros.
4. $D = 1592.74 + 1000 = 2592.74$ €.
5. Answer: `total` is approximately €$2592.74$. The loop does not know about the kinds of investment; a new kind (for example a share) would need only a new subclass.

### Example 3 (harder)

What do the three calls print? Watch out for overloading and overriding at the same time.

```java
class Customer {}
class Regular extends Customer {}

class PriceList {
  int price(Customer s) { return 100; }
}
class Sale extends PriceList {
  int price(Customer s) { return 90; }
  int price(Regular s) { return 80; }
}

PriceList c = new Sale();
Customer s = new Regular();
Regular t = new Regular();
System.out.println(c.price(t));
System.out.println(((Sale) c).price(t));
System.out.println(((Sale) c).price(s));
```

**Podatki:** `Sale` overrides `price(Customer)` and overloads it with `price(Regular)`; `c` has the static type `PriceList` and the dynamic type `Sale`; `s` has the static type `Customer`, and `t` has `Regular`
**Iščemo:** the three printed values

:::formula
Step 1 (compiler): the signature from the static type of the receiver and of the arguments. Step 2 (run time): the version with this signature from the dynamic type of the receiver.
:::

**Rešitev:**

1. `c.price(t)`: the static type of `c` is `PriceList`, which has only `price(Customer)`. A `Regular` is a `Customer`, so the signature `price(Customer)` is chosen.
2. At run time the object is a `Sale`, which overrides this signature: the result is $90$, not $80$. The method `price(Regular)` does not exist in `PriceList`, so the compiler could not choose it.
3. `((Sale) c).price(t)`: the static type is now `Sale` with both methods; for an argument of type `Regular` the most specific one is `price(Regular)`. The result is $80$.
4. `((Sale) c).price(s)`: the static type of the argument is `Customer`, and only `price(Customer)` matches. The dynamic type of the argument does not affect the choice of the overloaded method. The result is $90$.
5. Answer: the program prints `90`, `80` and `90`. The dynamic choice is made only by the receiver (the object before the dot), never by the arguments.

### Example 4: your turn

The interface `Taxable` has the method `double tax()`. `Goods` (price €$50$) have VAT at $22\,\%$, while a `Service` (price €$200$) has $9.5\,\%$. What is the total tax in the array `Taxable[] t = {new Goods(50), new Service(200)}`?

**Podatki:** goods €$50$, rate $0.22$; service €$200$, rate $0.095$
**Iščemo:** the sum of `t[i].tax()`

:::formula
Each class implements `tax()` in its own way; the sum through the interface: $D = \sum_i c_i\,s_i$.
:::

**Rešitev:**

1. The static type of the elements is `Taxable`, which has `tax()`; the call compiles.
2. Goods: $50 \cdot 0.22 = 11$ euros.
3. Work out the service yourself and add up.

:::premisli
What is the total tax?
---
Service: $200 \cdot 0.095 = 19$ euros; in total $11 + 19 = 30$ euros.
:::

## Pogoste napake

- **“The static type chooses the method.”** Wrong reasoning: `Product i` is a product, so `i.price()` comes from `Product`. For overridden methods the object decides. The static type only decides *whether* the call compiles and which signature applies.
- **Overloading instead of overriding.** `double price(int quantity)` in the subclass does not override `double price()` but adds a new method; the call `i.price()` stays the old one. The annotation `@Override` catches this kind of mistake at compile time.
- **Dynamic choice by argument.** As in Example 3: `price(s)` with `Customer s = new Regular()` does not choose `price(Regular)`. The compiler chooses an overloaded method from the static types of the arguments.
- **Instantiating an abstract class or an interface.** `new Investment(100, 0.03)` does not compile. We create a concrete subclass, but the variable can have the type `Investment`.
- **Forgotten `super(...)`.** If the superclass has no constructor without arguments, the subclass must call `super(...)` with arguments in the first line of its constructor.

## Povzetek

- `class B extends A`: `B` inherits fields and methods, adds new ones or overrides old ones; one superclass, an “is a” relationship.
- The constructor of a subclass first calls `super(...)`; `super.m()` calls the superclass version.
- Overriding: the same signature, chosen at run time from the dynamic type. Overloading: different parameters, chosen at compile time from the static types.
- The call `x.m(a)`: the signature from the static types of `x` and `a`, the version from the dynamic type of `x`.
- Abstract class: cannot be instantiated, can have state and abstract methods. Interface: no state, only constants and methods (public abstract, `default`, `static`, and since Java 9 private helper methods); a class can implement several.

## Za izpit

You must be able to state:

- the definitions of a subclass, overriding (conditions: signature, return type, access) and overloading,
- the static and dynamic type and the rule of dynamic binding in two steps,
- the order in `new`: the superclass constructor, then the field initialisation of the subclass, then the rest of the constructor,
- the difference between an abstract class and an interface, and when you choose which,
- upcasting, downcasting, `instanceof` and `ClassCastException`.

### Task 1

What does `new SavingsAccount(1000);` print? Justify every line of the output.

```java
class Account {
  double balance;
  Account(double s) {
    balance = s;
    print();
  }
  void print() {
    System.out.println(
      "A " + balance);
  }
}
class SavingsAccount extends Account {
  double interest = 0.02;
  SavingsAccount(double s) {
    super(s);
    print();
    super.print();
  }
  @Override
  void print() {
    System.out.println(
      "S " + balance * interest);
  }
}
```

**Rešitev:**

1. `new SavingsAccount(1000)` first allocates the object; all the fields get default values, `interest = 0.0`.
2. The first statement of the constructor is `super(1000)`: in `Account`, `balance = 1000.0` is set and `print()` is called.
3. The object already has the type `SavingsAccount`, so the overriding `print()` is executed. Since the initialisation `interest = 0.02` has not run yet, it prints `S 0.0`.
4. After returning from `super`, the field initialisers of the subclass are executed: `interest = 0.02`.
5. Then `print()` in the constructor of `SavingsAccount`: $1000 \cdot 0.02 = 20$, output `S 20.0`.
6. `super.print()` calls the version from `Account`: output `A 1000.0`.
7. Answer: `S 0.0`, `S 20.0`, `A 1000.0`. The lesson: do not call methods in a constructor that a subclass can override.

### Task 2

With the classes from Example 2 write a static method `Investment best(Investment[] t, int years)` that returns the investment with the largest return. What does it return for an array with savings of €$8000$ at $2.5\,\%$, a bond of €$6000$ with a coupon of $4.5\,\%$ and savings of €$4000$ at $5\,\%$ over $4$ years?

**Rešitev:**

1. The method (we assume a non-empty array):

```java
static Investment best(
    Investment[] t, int years) {
  Investment top = t[0];
  for (Investment n : t)
    if (n.gain(years)
        > top.gain(years))
      top = n;
  return top;
}
```

2. The method does not know the subclasses; the `gain` of each element is chosen dynamically.
3. Savings 1: $8000 \cdot (1.025^4 - 1) \approx 830.50$ euros.
4. Bond: $6000 \cdot 0.045 \cdot 4 = 1080$ euros.
5. Savings 2: $4000 \cdot (1.05^4 - 1) \approx 862.03$ euros.
6. Answer: the method returns the bond (return €$1080$). The highest interest rate ($5\,\%$) does not win, because the amount is small.

### Task 3

State precisely the conditions for overriding a method in Java and the rule of dynamic binding. Then justify for each line whether it compiles (`Investment` is abstract, `Goods implements Taxable`):
(a) `Investment n = new Investment(100, 0.03);`
(b) `Taxable o = new Goods(50);`
(c) `Investment m = new Bond(100, 0.04); Bond b = m;`
(d) in `Bond`: `private double gain(int years) {...}`

**Rešitev:**

1. Overriding: the same name and the same parameter types as in the superclass; the return type the same or a subtype; the access the same or wider; the method is not `static`, `final` or `private` in the superclass.
2. Dynamic binding: the compiler chooses the signature from the static types, and at run time the version of the receiver's dynamic type is executed.
3. (a) No: an abstract class cannot be instantiated.
4. (b) Yes: `Goods` implements `Taxable`, and upcasting is automatic.
5. (c) No: the static type of `m` is `Investment`; a downcast requires `(Bond) m`.
6. (d) No: `gain` is package-private in `Investment` (default access), and `private` is narrower access, which overriding forbids.
7. Answer: only (b) compiles.

## Drugače: Na sliki

We draw a hierarchy as a tree. An arrow points from the subclass to the superclass (“is a”), and a dashed arrow means “implements”.

:::risba skica
opis: Two trees made of boxes. Top: Savings and Bond each have a solid arrow up to the abstract class Investment, which has an arrow up to Object. Bottom: Goods and Service each have a dashed arrow up to the interface Taxable.
območje: 0; 0 .. 24; 19,5
pravokotnik: 9; 17 .. 15; 19
napis: 12; 18 | Object
pravokotnik: 4,5; 13 .. 19,5; 15
napis: 12; 14 | Investment (abstract)
pravokotnik: 2,5; 9 .. 11,5; 11
napis: 7; 10 | Savings
pravokotnik: 12,5; 9 .. 21,5; 11
napis: 17; 10 | Bond
puščica: 12; 15 -> 12; 17
puščica: 7; 11 -> 9; 13
puščica: 17; 11 -> 15; 13
pravokotnik: 4,5; 4,5 .. 19,5; 6,5
napis: 12; 5,5 | Taxable (interface)
pravokotnik: 3,5; 0,5 .. 10,5; 2,5
napis: 7; 1,5 | Goods
pravokotnik: 13,5; 0,5 .. 20,5; 2,5
napis: 17; 1,5 | Service
puščica: 7; 2,5 -> 9; 4,5 | | | črtkano
puščica: 17; 2,5 -> 15; 4,5 | | | črtkano
:::

Imagine the call `n.gain(5)` as a search from the bottom up: start at the class of the object and follow the arrows until you find a method with the chosen signature. The compiler, on the other hand, looks only at the box of the static type and everything above it.

## Drugače: Uporaba v stroki

- **Financial software.** Banks value thousands of kinds of instruments (bonds, options, loans) through a single interface, for example `value(date)`. Calculating the risk of a portfolio is a single loop; a new instrument only adds a class.
- **Optimisation.** Optimisation libraries require the objective function to implement an interface (for example the method `value(double[] x)`). In this way the same algorithm optimises production costs or the profit of a portfolio.
- **The “strategy” pattern.** A discount rule (by quantity, seasonal, for regular customers) is an object of the interface `Discount`; the shop replaces it without changing the code of the till.
- **Java collections.** `List`, `Set` and `Map` are interfaces; `ArrayList` and `LinkedList` implement `List`. Code written for `List` works with both (collections are the next topic).

## Drugače: Bolj natančno

**The Liskov substitution principle.** A subclass is correct if an object of the subclass can replace an object of the superclass without breaking the correctness of the program. An overriding method must not demand more (stricter conditions on the input) and must not promise less (a weaker result). The classic counterexample: `Square extends Rectangle` with the method `setWidth`, which also changes the height.

**The virtual method table.** When a class is loaded, the Java virtual machine (JVM) prepares a table of the addresses of its methods; an overriding method takes the same place as in the superclass. At run time a call becomes a single jump through the table of the object, so dynamic binding is almost as fast as an ordinary call.

**`final` and sealed classes.** A `final` method cannot be overridden, and a `final` class cannot be extended (`String`). Since Java 17 a class `sealed ... permits A, B` allows only the listed classes to inherit from it.

## Preveri se

? Which statement about interfaces in Java is correct?
- A class can implement at most one interface.
~ The limit of one applies to the superclass (`extends`), not to interfaces.
- An interface can have a constructor, which is called by `super()`.
~ An interface has no constructors and we cannot instantiate it.
+ A variable of an interface type can point to an object of any class that implements the interface.
- All the methods of an interface must be without a body.
~ The methods `default` and `static` have a body.
> This is upcasting; it is how a loop over `Taxable[]` processes both goods and services.

? What is the sum after `double v = 0; for (Product x : t) v += x.price();` is executed for `t = {new Product(50), new Discounted(50), new Discounted(100)}` from the introduction?
- $200$
~ All the prices were taken from `Product`, as if the static type made the choice.
+ $170$
- $160$
~ The discount was applied to the ordinary product too.
- $140$
~ For the discounted products the discount was subtracted twice ($40\,\%$ instead of $20\,\%$: $30$ and $60$); they should cost $40$ and $80$.
> $50 + 0.8 \cdot 50 + 0.8 \cdot 100 = 50 + 40 + 80 = 170$.

? A student wants to override `double price()` in `Discounted` and writes `double price(double discount) { return base * (1 - discount); }`. Then `Product i = new Discounted(100); i.price()` prints `100.0`. Where is the mistake?
- `Discounted` must be abstract.
~ There is no need for it to be abstract; all the methods of the class have a body.
+ The method has different parameters, so it is overloaded, not overridden.
- The call should be `super.price()`.
~ We use `super` inside a subclass to call the superclass version, not when calling from outside.
- Java does not allow methods with the same name in a subclass.
~ It does: with the same signature this is overriding, with a different one overloading.
> An overriding method must have the same parameter types; `@Override` would report the mistake at compile time.

? How does an abstract class differ from an interface?
- An abstract class can be instantiated, an interface cannot.
~ Neither of them can be instantiated with `new`.
- An interface can have object fields, an abstract class cannot.
~ The other way round: only an abstract class can have object fields, an interface only constants.
+ An abstract class can have state and a constructor, but a class inherits from only one.
- There is no difference, only the name is different.
~ The difference is in the state, the constructors and the number of superclasses or interfaces.
> That is why we choose an abstract class for shared state (`amount`) and an interface for a common ability of unrelated classes.

? A tax application has to follow a new law: real estate has its own rate. What is the best change if the loop adds up a `Taxable[]`?
- We add `if (x instanceof RealEstate)` with a new formula to the loop.
~ This works, but every new kind requires a change to the loop; polymorphism does not need that.
+ A new class `RealEstate implements Taxable` with its own method `tax()`.
- `RealEstate extends Goods`, and we add a new `if` to `Goods`.
~ Real estate is not goods (the “is a” relationship does not hold), and an `if` in the superclass destroys the independence of the classes.
- We add a method `realEstateTax()` to the interface.
~ All the classes would have to implement this method, although they do not need it.
> The existing code stays unchanged; the loop calls `tax()` dynamically.

:::simboli
D_1, D_2 | return on an individual investment | | €
D | total return or tax | | €
Z_1, Z_2 | amount invested | | €
p_1, p_2 | annual interest rate or coupon | | – | as a decimal number
n | number of years | | year
c_i | price of the $i$-th element | | €
s_i | tax rate of the $i$-th element | | –
i | index of the element in the array | |
:::
