# Object-Oriented Programming Concepts - Quick Reference

## 1. Encapsulation

**Definition:** Bundling data (fields) and methods that operate on that data within a single unit (class), and restricting direct access to some components.

**Key Elements:**
- Private fields
- Public methods (getters/setters)
- Data validation in methods
- Information hiding

**Example from Q1:**
```java
public class MoMoWallet {
    private double balance;           // Hidden from outside
    private String pin;               // Sensitive data protected
    
    public boolean deposit(double amount) {  // Controlled access
        if (amount <= 0) return false;       // Validation
        balance += amount;
        return true;
    }
    
    public double getBalance() {      // Read-only access
        return balance;
    }
    
    // NO setBalance() - balance can only change through deposit/withdraw
}
```

**Benefits:**
- Data integrity
- Security
- Flexibility (can change internal implementation)
- Control over data access

---

## 2. Inheritance

**Definition:** A mechanism where a new class (subclass) derives properties and behaviors from an existing class (superclass).

**Key Elements:**
- `extends` keyword
- `super()` call to parent constructor
- Inherited fields and methods
- Method overriding with `@Override`
- `final` methods cannot be overridden
- `protected` access for subclasses

**Example from Q2:**
```java
// Parent class
public class Vehicle {
    private final String registrationNumber;
    protected double baseFare;           // Accessible to subclasses
    
    public double calculateFare(double km) {
        return baseFare + RATE_PER_KM * km;
    }
}

// Child class
public class Trotro extends Vehicle {
    private String route;
    
    public Trotro(String reg, int capacity, double baseFare, String route) {
        super(reg, capacity, baseFare);  // Call parent constructor
        this.route = route;
    }
    
    @Override
    public double calculateFare(double km) {
        return baseFare + 0.80 * km;     // Different calculation
    }
}
```

**Benefits:**
- Code reuse
- Hierarchical organization
- Extensibility
- DRY (Don't Repeat Yourself)

---

## 3. Polymorphism

**Definition:** The ability of objects of different types to be accessed through the same interface, with each type responding in its own way.

**Two Types:**

### A. Compile-time Polymorphism (Method Overloading)
Same method name, different parameters:

```java
public static double calculateBonus(Employee e) {
    return e.calculatePay() * 0.10;
}

public static double calculateBonus(Employee e, double percent) {
    return e.calculatePay() * (percent / 100.0);
}
```

### B. Run-time Polymorphism (Method Overriding)
Same method signature, different implementations:

```java
// Parent class
public class Employee {
    public double calculatePay() {
        return monthlySalary;
    }
}

// Child classes
public class HourlyEmployee extends Employee {
    @Override
    public double calculatePay() {
        return (regularHours * rate) + (overtimeHours * rate * 1.5);
    }
}

public class CommissionEmployee extends Employee {
    @Override
    public double calculatePay() {
        return super.calculatePay() + (salesTotal * commissionRate);
    }
}

// Usage
Employee[] staff = new Employee[3];
staff[0] = new Employee("John", "E001", 5000);
staff[1] = new HourlyEmployee("Jane", "E002", 50, 180);
staff[2] = new CommissionEmployee("Bob", "E003", 3000, 10000, 0.05);

for (Employee e : staff) {
    System.out.println(e.calculatePay());  // Each calls its own version!
}
```

**Benefits:**
- Flexibility
- Code extensibility
- Interface uniformity
- Dynamic behavior

---

## 4. Abstraction

**Definition:** Hiding complex implementation details and showing only the essential features of an object.

**Two Mechanisms:**

### A. Abstract Classes
Cannot be instantiated, may have abstract and concrete methods:

```java
public abstract class Notification {
    private final String recipient;
    private final String message;
    
    // Concrete method (has implementation)
    public final String send() {
        if (!isValidRecipient()) {
            return "Failed to send";
        }
        return formatMessage();
    }
    
    // Abstract methods (no implementation)
    public abstract String getChannel();
    public abstract boolean isValidRecipient();
    public abstract double getCost();
}

// Concrete subclass MUST implement all abstract methods
public class SmsNotification extends Notification {
    @Override
    public String getChannel() { return "SMS"; }
    
    @Override
    public boolean isValidRecipient() {
        return recipient.matches("\\d{10}");
    }
    
    @Override
    public double getCost() {
        return Math.ceil(message.length() / 160.0) * 0.05;
    }
}
```

### B. Interfaces
Pure abstraction - only method signatures (before Java 8):

```java
public interface Schedulable {
    String schedule(String dateTime);
}

// A class can implement multiple interfaces
public class SmsNotification extends Notification implements Schedulable {
    @Override
    public String schedule(String dateTime) {
        return "SMS scheduled for " + dateTime;
    }
}
```

**Abstract Class vs Interface:**

| Feature | Abstract Class | Interface |
|---------|---------------|-----------|
| Fields | Can have instance fields | Only constants (public static final) |
| Constructor | Can have constructors | No constructors |
| Methods | Can mix abstract and concrete | Only abstract (pre-Java 8) |
| Inheritance | Single inheritance only | Multiple interfaces allowed |
| When to use | Shared implementation + state | Contract/capability definition |

**Benefits:**
- Simplifies complex systems
- Enforces contracts
- Separates interface from implementation
- Increases maintainability

---

## OOP Principles in Action

### Example: Why Our Design Works

```java
// ABSTRACTION: Define what notifications can do
public abstract class Notification {
    public abstract boolean isValidRecipient();
}

// INHERITANCE: Share common code
public class SmsNotification extends Notification {
    // Inherits recipient, message, send() method
}

// POLYMORPHISM: Use uniform interface
NotificationService service = new NotificationService();
service.add(new SmsNotification("0244567890", "Hello"));
service.add(new EmailNotification("user@ug.edu.gh", "Hi"));
service.add(new PushNotification("tok_xyz", "Hey"));

// Same method, different behavior for each type
double cost = service.sendAll();  // Each notification validates and sends differently

// ENCAPSULATION: Hide internal details
// Users can't directly modify recipient or see how validation works
// They must use the public send() method
```

---

## Key Java Keywords Summary

- `class`: Defines a class
- `extends`: Inheritance (one superclass)
- `implements`: Implements interface(s) (can be multiple)
- `abstract`: Cannot be instantiated
- `interface`: Pure contract/abstraction
- `final`: Cannot be overridden (methods) or changed (variables)
- `private`: Accessible only within the class
- `protected`: Accessible within package and subclasses
- `public`: Accessible everywhere
- `static`: Belongs to class, not instance
- `super`: Reference to parent class
- `this`: Reference to current object
- `@Override`: Annotation to indicate method overriding
- `instanceof`: Check object type at runtime

---

## Common Patterns

### 1. Template Method Pattern (Abstract class with concrete method)
```java
public abstract class Notification {
    public final String send() {
        if (!isValidRecipient()) return "Failed";
        return doSend();  // Subclasses provide implementation
    }
    
    protected abstract String doSend();
}
```

### 2. Strategy Pattern (Different algorithms via polymorphism)
```java
Employee[] staff = getEmployees();
for (Employee e : staff) {
    double pay = e.calculatePay();  // Different calculation for each type
}
```

### 3. Factory Pattern (Create objects without specifying exact class)
```java
public static Notification createNotification(String type, String recipient, String message) {
    switch (type) {
        case "SMS": return new SmsNotification(recipient, message);
        case "EMAIL": return new EmailNotification(recipient, message);
        case "PUSH": return new PushNotification(recipient, message);
        default: throw new IllegalArgumentException("Unknown type");
    }
}
```

---

## Tips for Understanding Your Code

1. **Trace method calls**: When you see `employee.calculatePay()`, ask:
   - What is the declared type of `employee`?
   - What is the actual type of the object?
   - Which version of `calculatePay()` will be called?

2. **Follow the hierarchy**: Draw class diagrams to visualize relationships

3. **Test polymorphism**: Try this:
   ```java
   Employee e = new HourlyEmployee("John", "E001", 50, 180);
   System.out.println(e.getRole());  // Prints "Hourly", not "Salaried"
   ```

4. **Understand `super`**:
   - `super(...)` calls parent constructor
   - `super.method()` calls parent's version of method

5. **Remember access levels**:
   - `private`: Only this class
   - (default): Package-level
   - `protected`: Package + subclasses
   - `public`: Everyone

---

## Common Questions & Answers

**Q: Why can't I instantiate an abstract class?**
A: Abstract classes are incomplete - they have abstract methods without implementation. Only concrete subclasses that implement all abstract methods can be instantiated.

**Q: What's the difference between overloading and overriding?**
A: 
- Overloading: Same name, different parameters, same class (compile-time)
- Overriding: Same signature, different classes (parent/child), runtime decision

**Q: Can I override a final method?**
A: No, that's the point of `final` - to prevent overriding.

**Q: Why use interfaces when we have abstract classes?**
A: 
- Multiple inheritance of type
- Cleaner separation of contract and implementation
- More flexible composition

**Q: When should I use inheritance vs composition?**
A: 
- Inheritance: "is-a" relationship (Taxi IS-A Vehicle)
- Composition: "has-a" relationship (Wallet HAS-A balance)

---

Remember: Understanding these concepts deeply will help you not just pass this course, but become a better programmer. Take time to experiment and modify the code!
