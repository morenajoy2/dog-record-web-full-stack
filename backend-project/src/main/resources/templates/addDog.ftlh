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
            color: #007bff;
        }

        p {
            text-align: center;
            margin-top: 10px;
        }

        form {
            text-align: center;
            width: 500px;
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
            width: 55%;
            padding: 10px;
            margin-bottom: 10px;
            border: 1px solid #ccc;
            border-radius: 10px;
            display: inline-block;
        }

        input[type="file"] {
            width: 55%;
            padding: 10px;
            margin-bottom: 10px;
            border: 1px solid #ccc;
            border-radius: 10px;
            display: inline-block;
            height:auto;
        }

        button[type="submit"] {
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 5px;
            padding: 10px 20px;
            cursor: pointer;
        }

        button[type="submit"]:hover {
            background-color: #0056b3;
        }
    </style>
    <title>Add New Dog</title>
</head>
<body>
<div>
    <ul class="menu">
        <li><a href="/dogs">Show Dog Records</a></li>
    </ul>
</div>
<h2>Add New Dog</h2>
<form method="POST" action="/add-dog">

    <label for="image">Image:</label>
    <input type="text" id="image" name="image" placeholder="Image" required><br>

    <label for="breed">Breed:</label>
    <input type="text" id="breed" name="breed" placeholder="Breed" required><br>

    <label for="age">Age:</label>
    <input type="text" id="age" name="age" placeholder="Age" required><br>

    <label for="gender">Gender:</label>
    <input type="text" id="gender" name="gender" placeholder="Gender" required><br>

    <label for="status">Status:</label>
    <input type="text" id="status" name="status" placeholder="Status" required><br>

    <label for="story">Story:</label>
    <input type="text" id="story" name="story" placeholder="Story" required><br>

    <button type="submit">Create New Dog</button>
</form>
</body>
</html>