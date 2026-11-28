#!/bin/bash
# PDF di output/ da eliminare dopo le correzioni a spec/ del 28 novembre 2026
# (ERRORS_FOUND.md, punti 2, 3, 19, 20). Percorsi relativi a output/, che è
# pubblicato tale e quale sotto https://www.bzimage.it/lect/.
#
# Uso:
#   ./elimina_pdf_obsoleti.sh [RADICE]   cancella i PDF sotto RADICE (default: output)
#   ./elimina_pdf_obsoleti.sh --lista    stampa i percorsi relativi (es. per FTP)
#   ./elimina_pdf_obsoleti.sh --lftp     stampa comandi per lftp: rm -f <percorso>
#
# Per ogni file sono elencate la forma PREFIX e quella NOPREFIX: localmente
# esiste in genere solo una delle due, quella mancante viene ignorata.

set -u

# 1. Estratti con paginazione corretta: vanno rigenerati con lo stesso nome.
RIGENERARE=(
  DF/A/NAT/DF-A-NAT-06-Battesimo_del_Signore.pdf
  DF/A/TP/DF-A-TP-2-II.pdf
  DF/A/TP/DF-A-TP-3-III.pdf
  DF/A/TP/DF-A-TP-7-VII.pdf
  DF/A/TP/DF-A-TP-9-Domenica_di_Pentecoste.pdf
  DF/A/DPDS/DF-A-DPDS-0624-24_GIU_NATIVITA_DI_SAN_GIOVANNI_BATTISTA.pdf
  DF/C/TRI/DF-C-TRI-1-Giovedi_Santo_Vespertina_Cena_del_Signore.pdf
  FETF/TQ/FETF-TQ-30-III_Settimana_Messa_ad_Libitum.pdf
  FETF/TQ/FETF-TQ-31-III_Settimana_Lunedi.pdf
  FETF/TQ/FETF-TQ-32-III_Settimana_Martedi.pdf
  FETF/TQ/FETF-TQ-33-III_Settimana_Mercoledi.pdf
  FETF/TQ/FETF-TQ-34-III_Settimana_Giovedi.pdf
  FETF/TQ/FETF-TQ-35-III_Settimana_Venerdi.pdf
  FETF/TQ/FETF-TQ-36-III_Settimana_Sabato.pdf
  FETF/TQ/FETF-TQ-46-IV_Settimana_Sabato.pdf
  DF/B/AVV/DF-B-AVV-01-I.pdf
)

# 2. Vecchi nomi non più prodotti da spec/ (i link già distribuiti smettono di funzionare).
ORFANI=(
  DF/A/NAT/DF-A-NAT-02-SANTA_FAMIGLIEA_DI_GESU_MARIA_E_GIUSEPPE.pdf
  DF/B/NAT/DF-B-NAT-02-SANTA_FAMIGLIEA_DI_GESU_MARIA_E_GIUSEPPE.pdf
  DF/C/TO/DF-C-TO-32-XXXI.pdf
  DF/A/TO/DF-A-TO-19-IX.pdf
)

percorsi() {
  local p dir base prefix
  for p in "${RIGENERARE[@]}" "${ORFANI[@]}"; do
    echo "$p"
    # forma NOPREFIX: basename senza la gerarchia ripetuta (es. DF-A-TP-)
    dir=${p%/*}; base=${p##*/}; prefix="${dir//\//-}-"
    echo "$dir/${base#"$prefix"}"
  done
}

case "${1:-}" in
  --lista) percorsi; exit 0 ;;
  --lftp)  percorsi | sed 's/^/rm -f /'; exit 0 ;;
  -h|--help) sed -n '2,13p' "$0"; exit 0 ;;
esac

ROOT=${1:-output}
cd "$(dirname "$0")" || exit 1
[ -d "$ROOT" ] || { echo "directory $ROOT inesistente" >&2; exit 2; }

n=0
while read -r p; do
  if [ -f "$ROOT/$p" ]; then
    rm -v -- "$ROOT/$p" && n=$((n + 1))
  fi
done < <(percorsi)
echo "Eliminati $n file da $ROOT/"
