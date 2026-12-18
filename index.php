<?php
include 'conexion.php';

$sql = "SELECT * FROM deliveries";
$result = mysqli_query($conn, $sql);

 while($row = mysqli_fetch_assoc($result)){
    echo $row['id'];
 }
?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ajouter une livraison</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-slate-100 py-8 px-4">

    <div class="bg-white max-w-md mx-auto p-6 rounded-xl shadow-md">
        <h1 class="text-2xl font-bold text-center text-teal-700 mb-4">Ajouter une livraison</h1>

        <form action="index.php" method="POST">>

            <label for="order_reference" class="block mt-4 mb-1 font-bold text-slate-700">Référence de la commande</label>
            <input type="text" id="order_reference" name="order_reference" required
                class="w-full p-2 border border-slate-300 rounded-md focus:outline-none focus:border-teal-700">

            <label for="description" class="block mt-4 mb-1 font-bold text-slate-700">Description</label>
            <textarea id="description" name="description" rows="3" required
                class="w-full p-2 border border-slate-300 rounded-md focus:outline-none focus:border-teal-700"></textarea>

            <label for="amount" class="block mt-4 mb-1 font-bold text-slate-700">Montant (DH)</label>
            <input type="number" id="amount" name="amount" min="0.01" step="0.01" required
                class="w-full p-2 border border-slate-300 rounded-md focus:outline-none focus:border-teal-700">

            <label for="delivery_date" class="block mt-4 mb-1 font-bold text-slate-700">Date de livraison</label>
            <input type="date" id="delivery_date" name="delivery_date" required
                class="w-full p-2 border border-slate-300 rounded-md focus:outline-none focus:border-teal-700">

            <label for="status" class="block mt-4 mb-1 font-bold text-slate-700">Statut</label>
            <select id="status" name="status" required
                class="w-full p-2 border border-slate-300 rounded-md focus:outline-none focus:border-teal-700">
                <option value="pending">pending</option>
                <option value="delivered">delivered</option>
            </select>

            <label for="courier_id" class="block mt-4 mb-1 font-bold text-slate-700">Livreur</label>
            <select id="courier_id" name="courier_id" required
                class="w-full p-2 border border-slate-300 rounded-md focus:outline-none focus:border-teal-700">
                <option value="">-- Choisir un livreur --</option>
                <option value="1">Livreur 1</option>
                <option value="2">Livreur 2</option>
                <option value="3">Livreur 3</option>
                <option value="4">Livreur 4</option>
                <option value="5">Livreur 5</option>
                <option value="6">Livreur 6</option>
            </select>

            <button type="submit"
                class="w-full mt-6 p-3 bg-teal-700 text-white rounded-md hover:bg-teal-800">
                Enregistrer
            </button>
        </form>
    </div>

</body>
</html>
