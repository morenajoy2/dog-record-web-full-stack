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
            border-collapse: collapse;
            width: 70%;
            margin-top: 20px;
            margin-right: 5px;
            margin-left: 5px;
            margin-bottom: 100px;
            background-color: #F5F5DC;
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
            color: white;
        }

        p {
            text-align: center;
            margin-top: 10px;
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

        button {
            border: none;
            padding: 0;
            background: none;
            cursor: pointer;
        }

        button a {
            color: black;
            text-decoration: none;
            padding: 5px 20px;
            border-radius: 5px;
        }

        button.edit a {
            background-color: green;
            color: black;
        }

        button.delete a {
            background-color: red;
            color: black;
        }

        button.add a {
            background-color: blue;
            color: black;
        }

        button.search a {
            background-color: yellow;
            color: black;
        }
    </style>

    <title>Dog adoption</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
</head>

<body>
<div>
    <ul class="menu">
        <li><a href="/dogs">Show Dog Records</a></li>
        <li><a href="/dogs">Show Dog Records</a></li>
    </ul>
</div>
<h2>List of Dogs</h2>

<div style="display: flex; justify-content: center;">
    <button class="search" style="margin-right: 10px;">
        <a href="/search?id=1">Search</a>
    </button>
    <button class="add"><a href="/add-dog">Add Dog</a></button>
</div>

<div class="table-container">
    <table class="table">
        <tr>
            <th>Dog Id</th>
            <th>Image</th>
            <th>Breed</th>
            <th>Age</th>
            <th>Gender</th>
            <th>Story</th>
            <th>Status<th>
            <th>Edit</th>
            <th>Delete</th>
        </tr>
        <#list dogs as dog>
            <tr>
                <td>${dog.id}</td>
                <td><img src="${dog.image}" alt="${dog.image}" width="50" height="30"></td>
                <td>${dog.breed}</td>
                <td>${dog.age}</td>
                <td>${dog.gender}</td>
                <td>${dog.status}<td>
                <td>${dog.story}</td>
                <td>
                    <button class="edit">
                        <a href="/edit-dog/${dog.id}">Edit</a>
                    </button>
                </td>
                <td>
                    <button class="delete">
                        <a href="/delete-dog/${dog.id}">Delete</a>
                    </button>
                </td>
            </tr>
        </#list>
    </table>
</div>
</body>
</html>