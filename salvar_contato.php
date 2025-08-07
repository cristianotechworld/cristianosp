<?php
$pdo = new PDO("mysql:host=localhost;dbname=cristiano_tech_world", "usuario", "senha");

$nome = $_POST['nome'];
$email = $_POST['email'];
$mensagem = $_POST['mensagem'];

$sql = "INSERT INTO contatos (nome, email, mensagem) VALUES (?, ?, ?)";
$stmt = $pdo->prepare($sql);
$stmt->execute([$nome, $email, $mensagem]);

echo "Mensagem salva com sucesso!";
?>
