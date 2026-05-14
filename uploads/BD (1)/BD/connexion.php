<?php 
	      define('bd','mysql:host=localhost;dbname=bd_webmarko');
        define('user','root');
        define('pswd','');
        //try{
            //$connDB=new PDO(DB_DSN,DB_USER,DB_PASS);
        //$dsn = "mysql:host='localhost';dbname='ecole'";
        //$utilisateur = 'root';
        //$mdp = '';
          // création d'un objet PDO et connexion
          
        try {
               $connDB = new PDO(bd, user, pswd);  
            } catch (Exception $erreur) {
                echo "Erreur : ".$erreur->getMessage(); 
                exit();
              }
?>