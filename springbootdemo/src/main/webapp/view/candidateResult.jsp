<%@ page language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Candidate Result</title>
    <link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
<h2>Welcome to ${course} Course</h2>
<div class="result-container">
    <h3>Candidate Details</h3>
    <p><strong>ID:</strong> ${candidate.cid}</p>
    <p><strong>Name:</strong> ${candidate.cname}</p>
    <p><strong>Mark 1:</strong> ${candidate.mark1}</p>
    <p><strong>Mark 2:</strong> ${candidate.mark2}</p>
    <p><strong>Mark 3:</strong> ${candidate.mark3}</p>
    <p><strong>Mark 4:</strong> ${candidate.mark4}</p>
    <p><strong>Mark 5:</strong> ${candidate.mark5}</p>
    <hr>
    <p><strong>Total:</strong> ${total}</p>
    <p><strong>Percentage:</strong> ${percentage}%</p>
</div>
<br>
<a href="/" class="link-button">Back to Home</a>
</body>
</html>