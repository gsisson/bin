#!/usr/bin/env bash



for f in `ls *Flight*.csv | grep -v fixed` ; do
  echo "     $f"
  echo "  => ${f}.fixed.FP.csv"
  awk '
    BEGIN { FS=OFS="," }
    $88 < 0 && $88 != "" { $88 = "0.0" }
    1' "$f" > "${f}.fixed.FP.csv"
done
