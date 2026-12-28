#!/bin/bash

# Menentukan nama file input dan output
INPUT_FILE="system_logs.txt"
OUTPUT_FILE="error_report.txt"

# Memfilter baris yang mengandung kata "ERROR" dan menyimpannya ke file output
grep "ERROR" "$INPUT_FILE" > "$OUTPUT_FILE"

# Menghitung jumlah baris error yang ditemukan
ERROR_COUNT=$(wc -l < "$OUTPUT_FILE")

# Menampilkan pesan hasil di terminal
echo "Proses filtering selesai!"
echo "Total error ditemukan: $ERROR_COUNT"
echo "Hasil disimpan di file: $OUTPUT_FILE"