<?php
	require 'db.php';
	$db = getDb("idojaras");

	$tmp=$db->query("select varos.*, round(avg(naplobej.hom),2) as atlagh from varos
left join naplobej on varos.id=naplobej.varos_id
where varos.lakossag > 1
group by varos.id
order by lakossag desc;");
	$varos=$tmp->fetchAll(PDO::FETCH_ASSOC);


	$tmp=$db->query("select * from naplobej
					order by datum asc;");
	$naplobej = [];

	while($e=$tmp->fetch(PDO::FETCH_ASSOC)){
		$naplobej[$e["varos_id"]][]=$e;
	}


?>

<!DOCTYPE html>
<html lang="hu">
    <head>
		<meta charset="utf-8">
		<meta name="viewport" content="width=device-width, initial-scale=1.0">
		<title>ZH</title>
		<link rel="stylesheet" type="text/css" href="style.css">
	</head>
	
    <body>
		<header> <h1>Időjárás</h1> <p>Ádám Antal Albert, T17GER</p></header>
		<main id="tartalom">
        

		<section>
			<table id="tablazat">
				<tr><th>Név</th> <th>Lakosság</th> <th>Átlaghőmérséklet</th></tr>
				<?php foreach($varos as $va):?>
				<tr class="varosadatok"><td><?php echo $va["varosnev"] ?></td> <td><?php echo $va["lakossag"]. " millió fő"?> </td> <td><?php echo number_format($va["atlagh"], 2) . " °C"?></td></tr>
				<tr><td colspan="3">
					<ul>
						<?php if(isset($naplobej[$va["id"]])): ?>
						<?php foreach($naplobej[$va["id"]] as $na):?>
						<li><?php echo $na["datum"] . ": ". $na["hom"] . " °C"?></li>
						<?php endforeach;?>
						<?php else:?>
						<i><?php echo "Nincs adat."?></i>
						<?php endif;?>
					</ul>
					<?php endforeach;?>
				</td></tr>
			</table>
		
		<aside id="naplozas"><form action="log.php" method="post">
			<h2>Hőmérséklet naplózása</h2>
			<br>
			<label for="vnev">Város:</label>
			<select id="vnev" name="varos">
				<?php foreach($varos as $va):?>
				<option value="<?php echo $va["id"]?>"><?php echo $va["varosnev"]?></option>
				<?php endforeach;?>
			</select>
			<br><br>
			<label for="date">Dátum:</label>
			<input type="date" id="date" name="datum">
			<br><br>
			<label for="homers">Hőmérséklet:</label>
			<input type="text" name="homers" id="homers">
			<br><br>
			<input type="submit" name="kuldes" id="Küldés" value="Küldés">


			</form>
		</aside>
		
		</section>
	</main>
    </body>
	
</html>
