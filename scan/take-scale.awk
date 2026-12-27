/^sheet [0-9]+: [0-9.]+ mm in [0-9]+ frames, [0-9.]+ px$/ && $6 >= 6 && $8 < 3 {
    side = $3 + 0
    for (i = ++sheets; i > 1 && sides[i - 1] > side; i--) sides[i] = sides[i - 1]
    sides[i] = side
}
/^sheet [0-9]+ was moved between / {
    match($0, /by about [0-9]+ cm/)
    gap = substr($0, RSTART + 9) / 100
    if (gap > apart) { apart = gap; astray = $2 }
}
/^misfit of the sensors: turning [0-9.]+, speed [0-9.]+, travel [0-9.]+,/ {
    sensed = 1
    for (i = 6; i <= 10; i += 2) if ($i + 0 > misfit) misfit = $i + 0
}
END {
    if (sheets) median = (sides[int((sheets + 1) / 2)] + sides[int((sheets + 2) / 2)]) / 2
    if (!sensed) why = "No sensor check in metres.txt; retry"
    else if (misfit >= 2) why = sprintf("Drift: sensor misfit %.2f, limit 2; film again", misfit)
    else if (astray) why = sprintf("Walk does not close: sheet %d is %.1f m off", astray, apart)
    else if (sheets && (median <= 155 || median >= 165)) why = sprintf("Wrong scale: sheets %.1f mm, not 160; film again", median)
    if (why) { print why; exit 1 }
    if (sheets) printf "sheets %.1f of 160 mm, sensors %.2f\n", median, misfit
    else printf "scale from sensors only, misfit %.2f\n", misfit
}
