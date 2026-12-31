---
izvirnik: 0ce5e3b07208
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

First a puzzle. An app on a phone keeps the battery level of three devices in an array. What does this program print? Guess before you read on.

```java
int[] battery = {80, 45, 12};
System.out.println(battery[3]);
System.out.println("End");
```

It prints neither a number nor the word “End”. The program stops with the red message `ArrayIndexOutOfBoundsException: Index 3 out of bounds for length 3`. The array has indices from $0$ to $2$; there is no index $3$.

The puzzle reveals two problems of real programs. First: something can go wrong at run time (a wrong index, the user types “twenty” instead of $20$, a file is missing), and the program should not simply crash because of it. Second: an array has a fixed length, but a contacts app does not know in advance how many contacts you will save. For the first problem Java has **exceptions**, for the second **collections**.

## Razlaga

After every piece there is a short question; the answer is in brackets.

**1. What an exception is.** An **exception** is an object that describes an error at run time. When Java comes across an error, it **throws** an exception: it interrupts the current method and hands the exception to the calling method, which hands it to its own caller, and so on. If nobody catches it, the program ends and prints the *stack trace*. Exceptions are classes with inheritance, e.g. `NumberFormatException` is a subclass of `IllegalArgumentException`, which is a subclass of `RuntimeException`.

*Preveri:* does `Integer.parseInt("twenty")` return $0$? (No, it throws a `NumberFormatException`.)

**2. Catching with `try`–`catch`.** We put code that can throw an exception into a `try` block. After it, in a `catch` block, we write what to do when there is an error.

```java
try {
    int year = Integer.parseInt(input);
    System.out.println("Born in " + year);
} catch (NumberFormatException e) {
    System.out.println("This is not a number: " + input);
}
```

When an exception is thrown in `try`, the rest of the `try` block is skipped and the first `catch` whose type matches is executed. The `finally` block (optional) is always executed, with an error or without one.

*Preveri:* if `input` equals `"2007"`, is the `catch` executed? (No, there is no error.)

:::premisli
We write `catch (Exception e)` before `catch (NumberFormatException e)`. What do you think happens? Why?
---
The compiler reports an error. Every `NumberFormatException` is also an `Exception`, so the first block would already catch it and the second would never be reachable. More specific types go first, general ones last.
:::

**3. Throwing your own with `throw`.** We can throw an exception ourselves when the data make no sense:

```java
if (percent < 0 || percent > 100) {
    throw new IllegalArgumentException("Wrong percentage: " + percent);
}
```

Some exceptions are **checked** (e.g. `IOException`): a method must catch them or announce them in its header with `throws IOException`. Exceptions derived from `RuntimeException` are **unchecked**, and the compiler does not require this for them.

*Preveri:* is the line right after `throw` in the same block still executed? (No, the method is interrupted there.)

**4. The list `ArrayList`.** A **list** is a collection of elements in order that grows and shrinks. The indices are as in an array, from $0$ onwards. We declare the variable with the more general type `List` but create the object as an `ArrayList`; this is the polymorphism you already know. All the collection classes are in the package `java.util`, so write `import java.util.*;` at the top of the file.

```java
List<String> apps = new ArrayList<>();
apps.add("Camera");       // at the end
apps.add(0, "Clock");     // at index 0, the others shift
String first = apps.get(0);
apps.remove(1);           // removes the element at index 1
int n = apps.size();
```

*Preveri:* what is `n`? ($1$, only `"Clock"` is left.)

**5. The dictionary `HashMap`.** A **dictionary** (map) stores pairs **key → value**. A key is unique: `put` with an existing key **overwrites** the old value. The method `get` returns the value, or `null` if the key does not exist.

```java
Map<String, String> contacts = new HashMap<>();
contacts.put("Ana", "041 111 222");
contacts.put("Bor", "031 333 444");
contacts.containsKey("Ana");                 // true
contacts.getOrDefault("Cene", "no contact"); // "no contact"
```

*Preveri:* what does `contacts.get("Cene")` return? (`null`.)

**6. Generics.** In `List<String>`, `String` is a **type parameter**: it tells us what kind of elements the collection stores. The compiler therefore rejects `apps.add(42)`, and you do not need to convert the type when you use `get`. A type parameter must be a class, not a primitive type: `List<int>` does not work, we write `List<Integer>`. Java converts between `int` and `Integer` by itself (*autoboxing*). You can also write a generic class yourself:

```java
class Pair<A, B> {
    A first; B second;
    Pair(A first, B second) { this.first = first; this.second = second; }
}
Pair<String, Integer> p = new Pair<>("Ana", 17);
```

*Preveri:* what is `B` in `p`? (`Integer`.)

**Comparison in a table.**

| | array `int[]` | `ArrayList<Integer>` | `HashMap<String, Integer>` |
|---|---|---|---|
| size | fixed | grows | grows |
| access | `t[i]` | `get(i)` | `get(key)` |
| length | `t.length` | `size()` | `size()` |

:::premisli
You have a `List<Integer> s` with the contents `[5, 7, 9]` and call `s.remove(1)`. Predict the contents of the list.
---
`[5, 9]`. Java understands an argument of type `int` as an **index**, so it removes the element at index $1$, which is $7$. To delete by value you use `s.remove(Integer.valueOf(1))`, which would remove nothing here, because $1$ is not in the list.
:::

## Rešeni primeri

### Example 1: a list of apps on the screen

On the home screen of a phone we keep the apps in a list. What does the program print?

```java
List<String> apps = new ArrayList<>();
apps.add("Camera");
apps.add("Map");
apps.add("Music");
apps.add(1, "Messages");
apps.remove(0);
System.out.println(apps + " " + apps.size());
```

**Podatki:** an empty list `apps`; the sequence of calls `add("Camera")`, `add("Map")`, `add("Music")`, `add(1, "Messages")`, `remove(0)`
**Iščemo:** the printed contents of the list and its size

:::formula
`add(x)` adds at the end; `add(i, x)` inserts at index $i$ and shifts those to the right of it; `remove(i)` removes index $i$ and moves those to the right of it to the left; `size()` is the number of elements.
:::

**Rešitev:**

1. After three `add` calls: `[Camera, Map, Music]`, because each one adds at the end.
2. `add(1, "Messages")`: `[Camera, Messages, Map, Music]`, because Map and Music shift to the right.
3. `remove(0)`: `[Messages, Map, Music]`, because the element at index $0$ is taken out.
4. Size: $4 - 1 = 3$.
5. Answer: the program prints `[Messages, Map, Music] 3`.

### Example 2: counting notifications with a dictionary

Overnight a phone received notifications from apps in this order: Viber, Gmail, Viber, Instagram, Viber, Gmail. We want to count the notifications by app.

```java
String[] notes = {"Viber", "Gmail", "Viber", "Instagram", "Viber", "Gmail"};
Map<String, Integer> counter = new HashMap<>();
for (String a : notes) {
    counter.put(a, counter.getOrDefault(a, 0) + 1);
}
```

**Podatki:** the array `notes` with $6$ strings (Viber, Gmail, Viber, Instagram, Viber, Gmail); an empty dictionary `counter`
**Iščemo:** `counter.get("Viber")`, `counter.get("Gmail")` and `counter.size()`

:::formula
`getOrDefault(k, 0)` returns the value of the key $k$, or $0$ if it does not exist; `put(k, v)` sets or overwrites the value.
:::

**Rešitev:**

1. Viber: the key does not exist yet, so $0 + 1 = 1$.
2. Gmail: $0 + 1 = 1$.
3. Viber: the key exists, $1 + 1 = 2$; `put` overwrites the old value.
4. Instagram: $0 + 1 = 1$.
5. Viber: $2 + 1 = 3$.
6. Gmail: $1 + 1 = 2$.
7. There are three different keys, so `size()` equals $3$, although there were $6$ calls of `put`.
8. Answer: Viber has $3$ notifications, Gmail $2$, and the dictionary has $3$ keys.

### Example 3: average battery with wrong inputs

Users of smartwatches type in their battery level by hand. The inputs are `"85"`, `"40%"`, `"120"`, `"17"`, `"63"`. We collect the valid percentages in a list, count the wrong ones, and then calculate the average of the valid ones.

```java
static int read(String s) {
    int x = Integer.parseInt(s);      // can throw NumberFormatException
    if (x < 0 || x > 100) {
        throw new IllegalArgumentException("Outside 0–100: " + x);
    }
    return x;
}

List<Integer> valid = new ArrayList<>();
int errors = 0;
for (String s : inputs) {
    try {
        valid.add(read(s));
    } catch (IllegalArgumentException e) {
        errors++;
    }
}
```

**Podatki:** `inputs` = `{"85", "40%", "120", "17", "63"}`; a whole percentage from $0$ to $100$ is valid
**Iščemo:** the contents of `valid`, the value of `errors` and the average of the valid ones

:::formula
An exception in `try` skips the rest of the block and jumps to the matching `catch`; `catch (T e)` catches the type $T$ and all its subclasses. The average $= \dfrac{\text{sum}}{\text{count}}$.
:::

**Rešitev:**

1. `"85"` is converted, is within the limits and is added: `[85]`.
2. `"40%"`: `parseInt` throws a `NumberFormatException`. This is a subclass of `IllegalArgumentException`, so the `catch` catches it; `add` is not executed. `errors` is $1$.
3. `"120"`: the conversion succeeds, but `read` throws an `IllegalArgumentException`. `errors` is $2$.
4. `"17"` and `"63"` are added: `[85, 17, 63]`.
5. Sum: $85 + 17 + 63 = 165$.
6. Average: $\dfrac{165}{3} = 55$.
7. Answer: the valid ones are $85$, $17$ and $63$, there are $2$ wrong inputs, and the average battery level is $55\,\%$.

### Example 4: your turn

The phone book in a phone is a dictionary `Map<String, String> phoneBook = new HashMap<>();`. We execute:

```java
phoneBook.put("Ana", "041 111 222");
phoneBook.put("Bor", "031 333 444");
phoneBook.put("Ana", "070 555 666");
```

**Podatki:** an empty dictionary `phoneBook`; three calls of `put`, two with the key `"Ana"`
**Iščemo:** `phoneBook.size()` and `phoneBook.get("Ana")`

:::formula
A key in a dictionary is unique; `put` with an existing key overwrites the value.
:::

**Rešitev:**

1. After the first two calls there are two keys in the dictionary, Ana and Bor.
2. The third call has a key that already exists. Finish it yourself: how many keys are there now and what does `get("Ana")` return?

:::premisli
What are `phoneBook.size()` and `phoneBook.get("Ana")`?
---
`size()` is $2$, and `get("Ana")` returns `"070 555 666"`. The third `put` does not add a new pair but overwrites Ana's old number.
:::

## Pogoste napake

- **`remove(1)` removes the value 1.** With `List<Integer>` an `int` argument is an index, not a value. From `[1, 2, 3]` it removes $2$. For a value write `remove(Integer.valueOf(1))`.
- **`put` with the same key adds a new entry.** A dictionary has each key at most once; the second `put` overwrites the old value and `size()` does not increase.
- **`get` returns 0 for a missing key.** It returns `null`. The line `int n = map.get("X");` therefore throws a `NullPointerException`, because `null` does not fit into an `int`. Use `getOrDefault("X", 0)`, or first `containsKey`.
- **`List<int>`.** Generics accept only classes. Write `List<Integer>`, `Map<String, Double>`.
- **An empty or too wide `catch`.** `catch (Exception e) {}` hides every error, including those you did not expect, and the program silently calculates wrong results. Catch the most specific type you can, and when there is an error at least print something or take action. A specific `catch` must stand before a general one, otherwise the compiler reports unreachable code.

## Povzetek

- An exception is an object that Java throws when there is an error at run time; it travels up through the calls until somebody catches it.
- `try { … } catch (Type e) { … } finally { … }`: `catch` catches the type and its subclasses; specific types before general ones; `finally` is always executed.
- With `throw new …` we throw an exception ourselves; checked exceptions must be caught or announced with `throws`.
- `ArrayList`: an ordered list of variable length; `add`, `add(i, x)`, `get(i)`, `remove(i)`, `size()`.
- `HashMap`: pairs key → value, unique keys; `put` overwrites, `get` returns `null` if the key does not exist.
- Generics (`List<String>`, `Pair<A, B>`) give type checking at compile time; the parameters are classes (`Integer`, not `int`).

## Za izpit

You must be able to state:

- the definition of an exception and the path of a thrown exception along the call stack to the first matching `catch` or to the end of the program,
- the rules of the `try`–`catch`–`finally` block: what is skipped when there is an exception, which `catch` is chosen (type and subclasses, specific before general), when `finally` is executed,
- the difference between checked and unchecked exceptions and what the compiler requires (`catch` or `throws`),
- how the methods `add`, `add(i, x)`, `get`, `remove(i)`, `size` of `ArrayList` and `put`, `get`, `getOrDefault`, `containsKey` of `HashMap` work,
- why a type parameter is a class (`Integer`, not `int`) and what generics check at compile time,
- the time complexity of the basic operations of a list and a dictionary, with a justification.

### Task 1

What does the program below print? For each pass of the loop write down the contents of the list `s`, the value of `sum` and the contents of the dictionary `m`.

```java
static int f(List<Integer> s, int i) {
    try {
        return 100 / s.get(2 * i);
    } catch (ArithmeticException e) {
        return -1;
    } finally {
        s.add(i);
    }
}

public static void main(String[] args) {
    List<Integer> s = new ArrayList<>(List.of(4, 0, 0));
    Map<String, Integer> m = new HashMap<>();
    int sum = 0;
    for (int i = 0; i < 5; i++) {
        try {
            sum += f(s, i);
            m.put("ok", m.getOrDefault("ok", 0) + 1);
        } catch (IndexOutOfBoundsException e) {
            m.put("outside", m.getOrDefault("outside", 0) + 1);
        }
    }
    System.out.println(sum + " " + s + " " + m.get("ok")
        + " " + m.get("outside") + " " + m.get("division"));
}
```

**Rešitev:**

1. The rules: integer division by $0$ throws an `ArithmeticException`, and `get` with an index outside the list throws an `IndexOutOfBoundsException`. The `finally` block in `f` is always executed, so `i` is added at the end of the list in every call, even when `f` returns a value or when an exception travels on to `main`.
2. $i = 0$: `s.get(0)` is $4$, `f` returns $\frac{100}{4} = 25$; `finally` adds $0$: `[4, 0, 0, 0]`. `sum` is $25$, `m` is `{ok=1}`.
3. $i = 1$: `s.get(2)` is $0$, the division throws an `ArithmeticException`, which is caught by the `catch` in `f`; `f` returns $-1$. `finally` adds $1$: `[4, 0, 0, 0, 1]`. `sum` is $25 - 1 = 24$, `m` is `{ok=2}`.
4. $i = 2$: `s.get(4)` is $1$, `f` returns $\frac{100}{1} = 100$; `finally` adds $2$: `[4, 0, 0, 0, 1, 2]`. `sum` is $24 + 100 = 124$, `m` is `{ok=3}`.
5. $i = 3$: the list has $6$ elements (indices from $0$ to $5$), so `s.get(6)` throws an `IndexOutOfBoundsException`. This is not a subclass of `ArithmeticException`, so the `catch` in `f` does not catch it; `finally` still adds $3$: `[4, 0, 0, 0, 1, 2, 3]`. The exception reaches `main`, the rest of the `try` block is skipped (`sum` and the key `ok` do not change), and `catch` sets `outside` to $1$.
6. $i = 4$: the list has $7$ elements, so `s.get(8)` throws an `IndexOutOfBoundsException` again; `finally` adds $4$: `[4, 0, 0, 0, 1, 2, 3, 4]`. `outside` is $2$.
7. The key `division` is not in the dictionary, so `get` returns `null`; when strings are joined it is printed as `null` and there is no exception.
8. Answer: the program prints `124 [4, 0, 0, 0, 1, 2, 3, 4] 3 2 null`.

### Task 2

State precisely the difference between checked and unchecked exceptions and the rule about the order of `catch` blocks. Then justify for each fragment whether it compiles; if it does, say what happens at run time.

(a) `static void save() { throw new IOException("disk"); }`
(b) `static void set(int p) { if (p < 0) throw new IllegalArgumentException("p"); }`
(c) `try { Integer.parseInt(s); } catch (IllegalArgumentException e) { } catch (NumberFormatException e) { }`
(d) `Map<String, int> m = new HashMap<>();`
(e) `Map<String, Integer> m = new HashMap<>(); int n = m.get("x");`

**Rešitev:**

1. Checked exceptions are the subclasses of `Exception` that are not subclasses of `RuntimeException` (e.g. `IOException`). A method in which they can arise must catch them with `catch` or announce them in its header with `throws`; the compiler checks this. Unchecked exceptions are the subclasses of `RuntimeException` (and of `Error`); the compiler requires nothing for them.
2. Order: when there is an exception, the first `catch` whose type is the type of the exception or its superclass is executed. A block for a subclass must therefore stand before the block for its superclass, otherwise it is unreachable and the compiler reports an error.
3. (a) No: `IOException` is checked, the method does not catch it and does not have `throws IOException`.
4. (b) Yes: `IllegalArgumentException` is a subclass of `RuntimeException`, so it is unchecked. The call `set(-1)` throws an exception that travels to the calling method; the call `set(5)` ends without an exception.
5. (c) No: `NumberFormatException` is a subclass of `IllegalArgumentException`, so the first block would already catch it; the second is unreachable.
6. (d) No: a type parameter must be a class; the correct form is `Map<String, Integer>`.
7. (e) Yes, it compiles, because Java converts a value of type `Integer` to `int` by itself. At run time `get` returns `null`, since the key does not exist, and converting `null` to `int` throws a `NullPointerException`.
8. Answer: (b) and (e) compile; (e) ends with a `NullPointerException` at run time.

### Task 3

We build a list with $n$ elements from an empty `ArrayList` in two ways: (A) we call `add(0, x)` $n$ times, (B) we call `add(x)` $n$ times. Derive how many moves of existing elements each way causes, and calculate the result for $n = 2000$. Ignore the enlarging of the internal array. Justify why there is no such effect with the dictionary `HashMap`.

**Rešitev:**

1. `add(0, x)` inserts at index $0$, so all the existing elements shift one place to the right. If there are $m$ elements in the list, there are $m$ moves.
2. Way A: in the successive calls there are $0, 1, 2, \dots, n - 1$ elements in the list, $0 + 1 + \dots + (n - 1) = \dfrac{n(n - 1)}{2}$ moves in total. This is $O(n^2)$.
3. Way B: `add(x)` adds at the end and does not move any element, $0$ moves in total; all $n$ calls together are $O(n)$.
4. For $n = 2000$: way A causes $\dfrac{2000 \cdot 1999}{2} = 1\,999\,000$ moves, which is an average of $\dfrac{1\,999\,000}{2000} = 999.5$ moves per call; way B causes none.
5. A dictionary does not store elements by consecutive indices. `put` uses `hashCode()` to calculate the bucket of the key and stores the pair in it, while the other pairs stay in place. So `put` is $O(1)$ on average, regardless of the number of pairs.
6. Answer: way A causes $\dfrac{n(n - 1)}{2}$ moves (for $n = 2000$ this is $1\,999\,000$), way B none; in a dictionary nothing moves when a pair is inserted.

## Drugače: Na sliki

Imagine the path of an exception as a call stack drawn from the bottom up:

:::risba skica
opis: A call stack as three rectangles one below the other. At the top is the call read("40%"), where parseInt throws an exception and read is interrupted. An arrow down shows that the exception falls into the loop in main; there try-catch catches it and the loop goes on. A dashed arrow down to the JVM shows the path if there were no catch: the program ends and prints the stack trace.
območje: 0; 0 .. 22; 9
pravokotnik: 0,5; 6,5 .. 9; 8,5 | rdeča
pravokotnik: 0,5; 3,5 .. 9; 5,5 | zelena
pravokotnik: 0,5; 0,5 .. 9; 2,5 | siva
napis: 4,75; 7,5 | read("40%") | sredina
napis: 4,75; 4,5 | loop in main | sredina
napis: 4,75; 1,5 | JVM | sredina
puščica: 4,75; 6,5 -> 4,75; 5,5
puščica: 4,75; 3,5 -> 4,75; 2,5 | | | črtkano
napis: 9,5; 7,5 | parseInt throws an exception | desno
napis: 9,5; 6 | the exception falls down | desno
napis: 9,5; 4,5 | try-catch catches the exception | desno
napis: 9,5; 3 | if there were no catch | desno
napis: 9,5; 1,5 | end and stack trace | desno
:::

And imagine collections as drawers. An `ArrayList` has numbered drawers without gaps:

| index | `[0]` | `[1]` | `[2]` |
|---|---|---|---|
| element | Camera | Messages | Music |

A `HashMap` has labels instead of numbers:

| key (label) | value |
|---|---|
| `"Ana"` | 070 555 666 |
| `"Bor"` | 031 333 444 |

In a list you search by the number of the drawer, in a dictionary by the label. Inserting into a list moves all the drawers from that place onwards one to the right; in a dictionary nothing moves.

## Drugače: Bolj natančno

**The hierarchy.** Everything that can be thrown inherits from `Throwable`. It has two subclasses: `Error` (serious problems of the environment, e.g. `StackOverflowError` with infinite recursion; we do not usually catch these) and `Exception`. The subclasses of `RuntimeException` are unchecked, the other `Exception` classes are checked: the compiler requires `catch` or `throws`. We make our own exception by inheritance, e.g. `class EmptyBattery extends Exception`.

**Time complexity.** `ArrayList.get(i)` is $O(1)$, `add(x)` at the end is $O(1)$ on average (when full, the internal array grows by a constant factor), while `add(0, x)` and `remove(0)` are $O(n)$, because all the elements shift. `HashMap.get` and `put` are $O(1)$ on average: `hashCode()` maps the key to a bucket, and equality is checked with `equals()`. That is why a class you use as a key must have `equals` and `hashCode` that agree with each other.

**Type erasure.** Generics exist only at compile time; in the executable code `List<String>` is just `List`. That is why you cannot write `new T()` or `new T[10]`, and why `List<int>` is not possible: internally the elements have the type `Object`.

## Preveri se

? Which statement about `HashMap<String, Integer>` is true?
- If you call `put` twice with the same key, the dictionary stores both pairs.
~ A key is unique: the second `put` overwrites the old value, and `size()` stays the same.
- `get` for a key that does not exist returns $0$.
~ It returns `null`. You get a default value with `getOrDefault(key, 0)`.
+ Each key appears at most once, and `get` returns `null` for a missing key.
- The elements are always in the order of insertion.
~ `HashMap` does not guarantee any order; `LinkedHashMap` does.
> A dictionary maps each key to exactly one value. A missing key gives `null`.

? `List<Integer> s = new ArrayList<>(List.of(1, 2, 3, 4));` then `s.remove(1);` and `s.add(0, 5);`. What does `s.get(1)` return?
- $2$
~ You get this if you think that `remove(1)` removes the value $1$. An `int` argument is an index.
- $5$
~ Indices start at $0$: the element $5$ is at index $0$, not $1$.
+ $1$
- $3$
~ You forgot that `add(0, 5)` shifts all the elements one place to the right.
> `remove(1)` removes index $1$ (the value $2$): `[1, 3, 4]`. `add(0, 5)`: `[5, 1, 3, 4]`. At index $1$ there is $1$.

? A solution of the problem “how many calls did Mum make” reads: (1) `Map<String, Integer> calls = new HashMap<>();` (2) Mum has not called yet. (3) `int n = calls.get("Mum");` gives $n = 0$. Where is the mistake?
- In step (1): the dictionary must be a `HashMap<String, int>`.
~ Generics do not accept primitive types; `Integer` is correct.
- Nowhere, the result is $0$.
~ For a missing key `get` does not return $0$ but `null`.
+ In step (3): `get` returns `null`, and the conversion to `int` throws a `NullPointerException`.
> The correct form is `int n = calls.getOrDefault("Mum", 0);`, which really does return $0$.

? Compare the array `String[]` and `ArrayList<String>`. Which statement is true?
+ You set the length of an array when you create it, while a list grows with `add`.
- A list has indices from $1$ onwards, an array from $0$.
~ Both have indices from $0$ to the length minus $1$.
- You can add numbers to a list as well as strings, because it is a collection.
~ `List<String>` accepts only strings; the compiler rejects `add(42)`. That is exactly the purpose of generics.
- An array throws an exception for a wrong index, while a list returns `null`.
~ `get` with a wrong index throws an exception too (`IndexOutOfBoundsException`).
> The main difference is the variable length; access by index is the same in both.

? You are writing an app that shows a friend's phone number as soon as their name is entered. There may be several thousand friends. What do you choose?
- A `String[]` with the numbers and a search with a loop.
~ An array has a fixed length, and a search with a loop goes through all the elements.
- An `ArrayList<String>` with names and numbers alternating.
~ It works, but searching by name is slow and awkward; a list does not describe pairs naturally.
+ A `HashMap<String, String>` with the name as the key and the number as the value.
- An `ArrayList<Integer>` with the numbers, because phone numbers are numbers.
~ Phone numbers are not numbers for calculating (spaces, a leading zero), and the name is missing too.
> A dictionary finds a value by its key in constant time on average, regardless of the number of friends.

:::simboli
i | index of an element in a list, or a loop counter | | | counts from 0
k | key in a dictionary (map)
T | type (class) of an exception | | | catch also catches the subclasses
:::
