<?php
$localhost = "localhost";
$dbname = "delivery_service";
$username = "root";
$password = "noobfreefir";


try{$conn = mysqli_connect($localhost, $username, $password, $dbname);
}
catch (mysqli_sql_exception) {
    echo "Erreur de connexion à la base de données : ";
}
if($conn){
    echo "Connexion réussie à la base de données.";
}
else
{
    echo "Erreur de connexion à la base de données : ";
}

?>