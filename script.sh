#!/usr/bin/env bash
set -euo pipefail

# Использование: ./script.sh /путь/к/логам файл_вывода.txt
# Ищет в обычных файлах каталога логов строки со словом 'php7.4',
# считает общее количество совпавших строк и выводит метки времени и длительность.

logs_dir="${1:-./logs}"
output_file="${2:-result.txt}"

start_epoch=$(date +%s)
start_iso=$(date -Iseconds)

# Подсчёт совпадений безопасно: поддержка больших файлов, пропуск бинарных.
# LC_ALL=C ускоряет grep; -R рекурсивно, -I пропускает бинарные, -h без имён файлов, -s подавляет ошибки
match_count=$(LC_ALL=C grep -RIs "php7\.4" -- "${logs_dir}" 2>/dev/null | wc -l | tr -d ' ')

end_epoch=$(date +%s)
end_iso=$(date -Iseconds)

duration=$(( end_epoch - start_epoch ))

{
	printf "start_time_epoch=%s\n" "$start_epoch"
	printf "start_time_iso=%s\n" "$start_iso"
	printf "end_time_epoch=%s\n" "$end_epoch"
	printf "end_time_iso=%s\n" "$end_iso"
	printf "duration_seconds=%s\n" "$duration"
	printf "matches=%s\n" "$match_count"
} > "$output_file"

# Также вывести результат в стандартный поток вывода (stdout)
cat "$output_file" 