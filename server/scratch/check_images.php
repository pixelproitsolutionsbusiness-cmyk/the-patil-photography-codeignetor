<?php
$m = new mysqli('127.0.0.1', 'root', '', 'u686584126_photography');

$r = $m->query('SELECT primaryLogo, secondaryLogo FROM system_settings WHERE id=1')->fetch_assoc();
echo "LOGO: " . json_encode($r) . "\n";

$res = $m->query('SELECT id, title, image FROM sliders');
while ($row = $res->fetch_assoc()) {
    echo "SLIDER " . $row['id'] . " (" . $row['title'] . "): " . $row['image'] . "\n";
}

$res2 = $m->query('SELECT id, image FROM gallery LIMIT 3');
while ($row2 = $res2->fetch_assoc()) {
    echo "GALLERY " . $row2['id'] . ": " . $row2['image'] . "\n";
}
