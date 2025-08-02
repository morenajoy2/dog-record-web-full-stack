<!DOCTYPE html>
<html>
<head>
    <style>
        .main {
            font-weight: bold;
            font-size: xx-large;
            background-color: tomato;
        }

        .table {
            color: black;
            margin: 0 auto;
        }

        body {
            font-family: Arial, sans-serif;
            background-color: #36454F;
            margin: 0;
            padding: 0;
        }

        .menu {
            list-style-type: none;
            margin: 0;
            padding: 10px;
            background-color: #000000;
            text-align: center;
        }

        .menu li {
            display: inline-block;
            margin-right: 20px;
        }

        .menu li a {
            color: white;
            text-decoration: none;
            padding: 10px 20px;
        }

        .menu li a:hover {
            background-color: #555;
        }

        h2 {
            text-align: center;
            color: yellow;
        }

        p {
            text-align: center;
            margin-top: 10px;
        }

        .table {
            border-collapse: collapse;
            width: 50%;
            margin-top: 20px;
            margin-right: 5px;
            margin-left: 5px;
            margin-bottom: 100px;
            background-color: #F5F5DC;
        }

        .table-container {
            text-align: center;
            margin: 0 auto;
        }

        th, td {
            border: 1px solid #000000;
            padding: 13px;
            margin: 5px;
            text-align: center;
        }

        th {
            background-color: grey;
            color: white;
        }

        tr:hover {
            background-color: #f5f5f5;
        }

        a {
            text-decoration: none;
            color: #007bff;
        }

        form {
            text-align: center;
            width: 330px;
            margin: 0 auto;
            padding: 20px;
            border: 10px solid #000;
            border-radius: 15px;
            background-color: #ccc;
        }

        label {
            display: inline-block;
            width: 30%;
            text-align: center;
        }

        input[type="text"] {
            width: 20%;
            padding: 10px;
            margin-bottom: 10px;
            border: 1px solid #ccc;
            border-radius: 10px;
            display: inline-block;
        }

        button[type="submit"] {
            background-color: #FFFF00;
            color: black;
            border: none;
            border-radius: 5px;
            padding: 10px 20px;
            cursor: pointer;
        }

        button[type="submit"]:hover {
            background-color: #0056b3;
        }
    </style>
    <title>Search Dog</title>
</head>
<body>
<div>
    <ul class="menu">
        <li><a href="/dogs">Show dogs</a></li>
        <li><a href="/add-dog">Add Dog</a></li>
    </ul>
</div>

<h2>Search Dog</h2>

<form method="GET" action="/search">
    <label for="id">Enter ID to search:</label>
    <input type="text" id="id" name="id" required>
    <button type="submit">Search</button>
</form>

<div class="table-container">
    <table class="table">
        <tr>
            <th>Dog ID</th>
            <th>Image</th>
            <th>Breed</th>
            <th>Age</th>
            <th>Gender</th>
            <th>Story</th>
            <th>Status</th>
        </tr>

        <#if dog??>
            <tr>
                <td>${dog.id}</td>
                <td><img src="${dog.image} alt="${dog.image}" width="50" height="30"></td>
                <td>${dog.breed}</td>
                <td>${dog.age}</td>
                <td>${dog.gender}</td>
                <td>${dog.status}</td>
                <td>${dog.story}</td>
            </tr>
        <#else>
            <tr>
                <td colspan="8">No results found.</td>
            </tr>
        </#if>
    </table>
</div>
</body>
</html>