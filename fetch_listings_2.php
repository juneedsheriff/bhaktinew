<?php

include_once './app/class/XssClean.php';

include_once './app/class/databaseConn.php';

include_once './app/lib/requestHandler.php';



$DatabaseCo = new DatabaseConn();

$xssClean = new xssClean();



// Retrieve and sanitize inputs

$country = isset($_POST['country']) ? $xssClean->clean_input($_POST['country']) : 'IN'; // Default to 'IN'

$state = isset($_POST['state']) ? trim($xssClean->clean_input($_POST['state'])) : '';

$city  = isset($_POST['city'])  ? trim($xssClean->clean_input($_POST['city']))  : '';

$town  = isset($_POST['town'])  ? trim($xssClean->clean_input($_POST['town']))  : '';

$filter_type = isset($_POST['filter_type']) ? $_POST['filter_type'] : 'combined';



// Build the base query (only approved, match main page)

$query = "SELECT * FROM temples WHERE status = 'approved' AND country = '" . mysqli_real_escape_string($DatabaseCo->dbLink, $country) . "'";



// Scenarios: state only, or state+city, or state+city+town (only non-empty values add a filter)

if ($filter_type === 'separate') {

    $filters = [];

    if ($state !== '') {

        $filters[] = "state = '" . mysqli_real_escape_string($DatabaseCo->dbLink, $state) . "'";

    }

    if ($city !== '') {

        $filters[] = "city = '" . mysqli_real_escape_string($DatabaseCo->dbLink, $city) . "'";

    }

    if (count($filters) > 0) {

        $query .= " AND (" . implode(' OR ', $filters) . ")";

    }

} else {

    // Combined: state only, or state+city, or state+city+town

    if ($state !== '') {

        $state_esc = mysqli_real_escape_string($DatabaseCo->dbLink, $state);

        $country_esc = mysqli_real_escape_string($DatabaseCo->dbLink, $country);

        $query .= " AND (state = '" . $state_esc . "' OR state = (SELECT state_id FROM state WHERE state_code = '" . $state_esc . "' AND country_code = '" . $country_esc . "' LIMIT 1))";

    }

    if ($city !== '') {

        $query .= " AND city = '" . mysqli_real_escape_string($DatabaseCo->dbLink, $city) . "'";

    }

    if ($town !== '') {

        $query .= " AND town = '" . mysqli_real_escape_string($DatabaseCo->dbLink, $town) . "'";

    }

}

$query .= " ORDER BY order_by ASC";

// Execute the query and handle results

$result = mysqli_query($DatabaseCo->dbLink, $query);



if (mysqli_num_rows($result) > 0) {

    $link = $DatabaseCo->dbLink;

    while ($Row = mysqli_fetch_assoc($result)) {

        $photos = $Row['photos'];

        $city_name = '';

        $state_name = '';

        $town_name = '';

        if (!empty($Row['city'])) {

            $cr = mysqli_query($link, "SELECT city_name FROM city WHERE city_id = '" . mysqli_real_escape_string($link, $Row['city']) . "' LIMIT 1");

            if ($cr && $crow = mysqli_fetch_assoc($cr)) {

                $city_name = $crow['city_name'];

            }

        }

        if (!empty($Row['state']) && !empty($Row['country'])) {

            $sr = mysqli_query($link, "SELECT state_name FROM state WHERE (state_code = '" . mysqli_real_escape_string($link, $Row['state']) . "' OR state_id = '" . mysqli_real_escape_string($link, $Row['state']) . "') AND country_code = '" . mysqli_real_escape_string($link, $Row['country']) . "' LIMIT 1");

            if ($sr && $srow = mysqli_fetch_assoc($sr)) {

                $state_name = $srow['state_name'];

            }

        }

        if (!empty($Row['town'])) {

            $tr = mysqli_query($link, "SELECT town_name FROM towns WHERE id = '" . mysqli_real_escape_string($link, $Row['town']) . "' LIMIT 1");

            if ($tr && $trow = mysqli_fetch_assoc($tr)) {

                $town_name = $trow['town_name'];

            }

        }

        $location = trim(implode(', ', array_filter([$city_name, $state_name, $town_name])));

        $title_display = $Row['title'] . ($location !== '' ? ', ' . $location : '');

        echo "<div class='listing'>

                <a href='temple-details.php?id={$Row['index_id']}'>

                    <img src='app/uploads/temple/{$photos}' alt=''>

                </a>

                <div class='listing-details'>

                    <a href='temple-details.php?id={$Row['index_id']}'>

                        <div class='listing-title'>" . htmlspecialchars($title_display) . "</div>

                    </a>

                    <div class='listing-rating text-dark'><a href='temple-details.php?id={$Row['index_id']}'>Read more</a></div>

                </div>

              </div>";

    }

} else {

    echo "<p>No listings found.</p>";

}

?>

