<?php
error_reporting(0);
ini_set('display_errors', 0);

header('Content-Type: application/json; charset=utf-8');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: GET, POST, DELETE');
header('Access-Control-Allow-Headers: Content-Type');

require_once 'db.php';

$action = $_GET['action'] ?? $_POST['action'] ?? '';
$input  = json_decode(file_get_contents('php://input'), true) ?? [];

// ── HASTA ────────────────────────────────────────────────────
if ($action === 'get_hastalar') {
    $stmt = $pdo->query("
        SELECT h.TC, h.Ad, h.Soyad, h.Dogum_Tarihi, h.Cinsiyet,
               h.Kan_Grubu, h.Telefon, b.Ad AS Bolum
        FROM HASTA h JOIN BOLUM b ON h.Bolum_ID = b.Bolum_ID
        ORDER BY h.Soyad, h.Ad
    ");
    echo json_encode($stmt->fetchAll());
}

elseif ($action === 'add_hasta') {
    $stmt = $pdo->prepare("
        INSERT INTO HASTA (TC, Bolum_ID, Ad, Soyad, Dogum_Tarihi, Cinsiyet, Kan_Grubu, Telefon)
        VALUES (:tc, :bolum_id, :ad, :soyad, :dogum, :cinsiyet, :kan, :tel)
    ");
    $stmt->execute([
        ':tc'       => $input['TC']           ?? '',
        ':bolum_id' => $input['Bolum_ID']     ?? '',
        ':ad'       => $input['Ad']           ?? '',
        ':soyad'    => $input['Soyad']        ?? '',
        ':dogum'    => $input['Dogum_Tarihi'] ?? '',
        ':cinsiyet' => $input['Cinsiyet']     ?? '',
        ':kan'      => $input['Kan_Grubu']    ?? '',
        ':tel'      => $input['Telefon']      ?? '',
    ]);
    echo json_encode(['success' => true]);
}

elseif ($action === 'delete_hasta') {
    $tc = $_GET['tc'] ?? '';
    $pdo->prepare("DELETE FROM HASTA WHERE TC = ?")->execute([$tc]);
    echo json_encode(['success' => true]);
}

// ── DOKTOR ───────────────────────────────────────────────────
elseif ($action === 'get_doktorlar') {
    $stmt = $pdo->query("SELECT * FROM DOKTOR ORDER BY Soyad");
    echo json_encode($stmt->fetchAll());
}

elseif ($action === 'add_doktor') {
    $stmt = $pdo->prepare("
        INSERT INTO DOKTOR (Ad, Soyad, Unvan, Uzmanlik)
        VALUES (:ad, :soyad, :unvan, :uzmanlik)
    ");
    $stmt->execute([
        ':ad'       => $input['Ad']       ?? '',
        ':soyad'    => $input['Soyad']    ?? '',
        ':unvan'    => $input['Unvan']    ?? '',
        ':uzmanlik' => $input['Uzmanlik'] ?? '',
    ]);
    echo json_encode(['success' => true]);
}

elseif ($action === 'delete_doktor') {
    $id = $_GET['id'] ?? 0;
    $pdo->prepare("DELETE FROM DOKTOR WHERE Doktor_ID = ?")->execute([$id]);
    echo json_encode(['success' => true]);
}

// ── HEMŞİRE ──────────────────────────────────────────────────
elseif ($action === 'get_hemsireler') {
    $stmt = $pdo->query("
        SELECT hs.Hemsire_ID, hs.TC, hs.Ad, hs.Soyad, hs.Vardiya, b.Ad AS Bolum
        FROM HEMSIRE hs JOIN BOLUM b ON hs.Bolum_ID = b.Bolum_ID
        ORDER BY hs.Soyad
    ");
    echo json_encode($stmt->fetchAll());
}

elseif ($action === 'add_hemsire') {
    $stmt = $pdo->prepare("
        INSERT INTO HEMSIRE (Bolum_ID, TC, Ad, Soyad, Vardiya)
        VALUES (:bolum_id, :tc, :ad, :soyad, :vardiya)
    ");
    $stmt->execute([
        ':bolum_id' => $input['Bolum_ID'] ?? '',
        ':tc'       => $input['TC']       ?? '',
        ':ad'       => $input['Ad']       ?? '',
        ':soyad'    => $input['Soyad']    ?? '',
        ':vardiya'  => $input['Vardiya']  ?? '',
    ]);
    echo json_encode(['success' => true]);
}

elseif ($action === 'delete_hemsire') {
    $id = $_GET['id'] ?? 0;
    $pdo->prepare("DELETE FROM HEMSIRE WHERE Hemsire_ID = ?")->execute([$id]);
    echo json_encode(['success' => true]);
}

// ── MUAYENE ──────────────────────────────────────────────────
elseif ($action === 'get_muayeneler') {
    $stmt = $pdo->query("
        SELECT m.Muayene_ID, m.Tarih,
               CONCAT(h.Ad,' ',h.Soyad) AS Hasta,
               CONCAT(d.Unvan,' ',d.Ad,' ',d.Soyad) AS Doktor,
               m.Tani, m.Tedavi
        FROM MUAYENE m
        JOIN HASTA  h ON m.Hasta_TC  = h.TC
        JOIN DOKTOR d ON m.Doktor_ID = d.Doktor_ID
        ORDER BY m.Tarih DESC
    ");
    echo json_encode($stmt->fetchAll());
}

elseif ($action === 'add_muayene') {
    $stmt = $pdo->prepare("
        INSERT INTO MUAYENE (Doktor_ID, Hasta_TC, Tani, Tedavi, Tarih)
        VALUES (:doktor_id, :hasta_tc, :tani, :tedavi, :tarih)
    ");
    $stmt->execute([
        ':doktor_id' => $input['Doktor_ID'] ?? '',
        ':hasta_tc'  => $input['Hasta_TC']  ?? '',
        ':tani'      => $input['Tani']      ?? '',
        ':tedavi'    => $input['Tedavi']    ?? '',
        ':tarih'     => $input['Tarih']     ?? '',
    ]);
    echo json_encode(['success' => true]);
}

elseif ($action === 'delete_muayene') {
    $id = $_GET['id'] ?? 0;
    $pdo->prepare("DELETE FROM MUAYENE WHERE Muayene_ID = ?")->execute([$id]);
    echo json_encode(['success' => true]);
}

// ── BÖLÜM ─────────────────────────────────────────────────────
elseif ($action === 'get_bolumler') {
    $stmt = $pdo->query("SELECT Bolum_ID, Ad FROM BOLUM ORDER BY Ad");
    echo json_encode($stmt->fetchAll());
}

else {
    echo json_encode(['error' => 'Gecersiz action']);
}
