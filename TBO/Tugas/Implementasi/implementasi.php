<?php 
$email1 = "devano@students.undip.ac.id";
$email2 = "devano@gmail.com";
$polaemail = "/^[A-Za-z0-9._%+-]+@students\.undip\.ac\.id$/";

$test1 = preg_match($polaemail, $email1);
$test2 = preg_match($polaemail, $email2);

echo "test 1 : ", $test1,"\n";
echo "test 2 : ", $test2;

?>