<?php
	require 'db.php';
	$db = getDb("idojaras");


    $errors=[];

    if(empty($_POST)){
        echo "nincs adat";
        exit;
    }

    if(empty($_POST["varos"])){
        echo "nincs város";
        exit;
    }
    $varos=$_POST["varos"];

    if(empty($_POST["datum"])){
        $errors["datum"]="kell dátum";
    }
    $datum=$_POST["datum"];
    
    if(empty($_POST["homers"])||$_POST["homers"]>55 || $_POST["homers"]<-20){
        $errors["hom"]= "nincs homers";
    }
    // else if($_POST["homers"]>55 || $_POST["homers"]<-20){
    //     $errors["home"] "lehetetlen homers";
    //     exit;
    // }
    $homers=$_POST["homers"];

    if(!empty($errors)){
        foreach($errors as $err){
            $_sesssion = echo $error."<br/>";
        }
        exit;
    }


    $tmp=$db->prepare("INSERT INTO naplobej (datum, hom, varos_id) VALUES (:datum, :hom, :varos);");

    $tmp->bindparam(":datum", $datum);
    $tmp->bindparam(":hom", $homers);
    $tmp->bindparam(":varos", $varos, PDO::PARAM_INT);

    $tmp->execute();

    header("location: index.php");
    exit;
?>