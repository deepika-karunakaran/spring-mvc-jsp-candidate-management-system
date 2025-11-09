# Spring MVC with JSP - Candidate Management System

A simple web application built with Spring MVC and JSP to demonstrate form handling, session management, and the MVC architecture pattern without using a database.

## Project Overview

This application allows users to add candidate information along with their marks in 5 subjects, calculates the total and percentage, and displays the results.

## Technologies Used

- **Spring Boot** - Framework for building the application
- **Spring MVC** - Web framework for handling HTTP requests
- **JSP (JavaServer Pages)** - View layer for rendering HTML
- **Jakarta Servlet API** - For session management
- **CSS** - For styling the user interface

---

## Spring MVC Architecture

### How Spring MVC Works

```
User Request → DispatcherServlet → Controller → Service/Logic → Model → View (JSP) → Response
```

1. **DispatcherServlet**: Front controller that receives all requests
2. **Controller**: Handles the request and processes business logic
3. **Model**: Holds the data to be displayed
4. **View (JSP)**: Renders the final HTML response
5. **ViewResolver**: Resolves the logical view name to actual JSP file

---

## Annotations Explained

### 1. `@Controller`

```java
@Controller
public class HomeController {
    // controller methods
}
```

**Purpose**: Marks a class as a Spring MVC controller that handles web requests.

**How it works**: 
- Spring automatically detects classes annotated with `@Controller` during component scanning
- Converts the class into a bean managed by Spring's IoC container
- Enables the class to handle HTTP requests and return views

---

### 2. `@RequestMapping`

```java
@RequestMapping("/")
public String home() {
    return "index";
}
```

**Purpose**: Maps HTTP requests to specific handler methods.

**How it works**:
- Can be used at class level (to map base URL) or method level
- Supports different HTTP methods (GET, POST, PUT, DELETE)
- The value "/" means this method handles requests to the root URL
- Returns a view name ("index" → resolves to index.jsp)

**Attributes**:
- `value` or `path`: URL pattern
- `method`: HTTP method (GET, POST, etc.)
- `params`: Required request parameters
- `headers`: Required headers

---

### 3. `@GetMapping`

```java
@GetMapping("/addCandidate")
public String showAddCandidateForm() {
    return "addCandidate";
}
```

**Purpose**: Shortcut for `@RequestMapping(method = RequestMethod.GET)`

**How it works**:
- Handles HTTP GET requests specifically
- Used when you want to display a page or retrieve data
- More readable and concise than `@RequestMapping`
- In our app: Shows the form to add candidate details

**When to use**: Fetching/displaying data, showing forms, safe operations

---

### 4. `@PostMapping`

```java
@PostMapping("/addCandidate")
public String addCandidate(@RequestParam("cid") int cid, ...) {
    // process form data
    return "candidateResult";
}
```

**Purpose**: Shortcut for `@RequestMapping(method = RequestMethod.POST)`

**How it works**:
- Handles HTTP POST requests specifically
- Used when submitting forms or modifying data
- More secure for sensitive data (not visible in URL)
- In our app: Processes the submitted candidate form

**When to use**: Form submissions, creating/updating data, non-idempotent operations

---

### 5. `@RequestParam`

```java
public String addCandidate(@RequestParam("cid") int cid,
                          @RequestParam("cname") String cname,
                          @RequestParam("mark1") int mark1) {
    // use parameters
}
```

**Purpose**: Binds HTTP request parameters to method arguments.

**How it works**:
- Extracts data from query strings (GET) or form data (POST)
- Automatically converts String values to the specified type (int, String, etc.)
- The name in quotes must match the form input name

**Example**:
```html
<input type="text" name="cid">
```
Maps to:
```java
@RequestParam("cid") int cid
```

**Attributes**:
- `value` or `name`: Parameter name
- `required`: Whether parameter is mandatory (default: true)
- `defaultValue`: Default value if parameter is missing

**Example with optional parameters**:
```java
@RequestParam(value = "page", defaultValue = "1") int page
```

---

### 6. `@ModelAttribute`

```java
@ModelAttribute("course")
public String course() {
    return "Java";
}
```

**Purpose**: Adds attributes to the model that are available to all views.

**How it works**:
- Method-level: Automatically called before any request handler
- Adds data to the Model that can be accessed in JSP
- Available across all views rendered by this controller
- In our app: Adds "course" attribute with value "Java" to all views

**Usage in JSP**:
```jsp
<h2>Welcome to ${course} Course</h2>
```

**Can also be used at parameter level**:
```java
public String processForm(@ModelAttribute Candidate candidate) {
    // Automatically binds form data to Candidate object
}
```

---

## Model Object Explained

### What is Model?

```java
public String addCandidate(..., Model model) {
    model.addAttribute("candidate", candidate);
    model.addAttribute("total", total);
    return "candidateResult";
}
```

**Purpose**: Container for data that needs to be passed from Controller to View.

**How it works**:
- Spring automatically injects Model object into handler methods
- Use `addAttribute(key, value)` to add data
- Data is accessible in JSP using EL (Expression Language): `${key}`

**Example**:
```java
model.addAttribute("total", 450);
```
Accessible in JSP as:
```jsp
<p>Total Marks: ${total}</p>
```

---

## Session Management

### HttpSession

```java
public String addCandidate(..., HttpSession session) {
    session.setAttribute("candidate", candidate);
}
```

**Purpose**: Stores data that persists across multiple requests for the same user.

**How it works**:
- Spring automatically injects HttpSession object
- Data stored in session remains available until session expires or is invalidated
- Different from Model (which is request-scoped)

**Difference between Model and Session**:
- **Model**: Data available only for current request
- **Session**: Data available across multiple requests until session ends

---

## Author

Deepi's Course - Spring MVC Tutorial