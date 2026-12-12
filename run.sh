#!/bin/bash

PEGASO_START_SCRIPT_PWD=$(pwd)

# this is a code snipped:
# from http://stackoverflow.com/questions/59895/can-a-bash-script-tell-what-directory-its-stored-in
# to understand what directory it's stored in bash script itself

PEGASO_SOURCE="${BASH_SOURCE[0]}"
while [ -h "$PEGASO_SOURCE" ]; do # resolve $SOURCE until the file is no longer a symlink
  PEGASO_DIR="$( cd -P "$( dirname "$PEGASO_SOURCE" )" && pwd )"
  PEGASO_SOURCE="$(readlink "$PEGASO_SOURCE")"
  [[ $PEGASO_SOURCE != /* ]] && PEGASO_SOURCE="$PEGASO_DIR/$PEGASO_SOURCE" # if $SOURCE was a relative symlink, we need to resolve it relative to the path where the symlink file was located
done
PEGASO_SCRIPT_DIR="$( cd -P "$( dirname "$PEGASO_SOURCE" )" && pwd )"
PEGASO_SCRIPT_FILE=$(basename "$PEGASO_SOURCE")
# end of snipped

cd "$PEGASO_SCRIPT_DIR"

# Percorsi relativi alla directory del progetto, anche quando si lancia da altrove.
SPECROOT="${EXTRACT_SPECROOT:-spec}"
OUTROOT="${EXTRACT_OUTROOT:-output}"
while [[ "$OUTROOT" != / && "$OUTROOT" == */ ]]; do
    OUTROOT="${OUTROOT%/}"
done

set -u
abort() {
    local n="$1"
    shift
    echo "$@" 
    echo "$@" >&2
    exit "$n"
}
get_conf() {
    local var="$1"
    local dir="$2"
    source "$dir/conf" || abort 3 "not a dir: $dir"    
}
get_master_name() {
    echo $MASTER_PDF_MD5.pdf
}

md5_is_ok() {
    local file="$1"
    local md5="$2"
    local cs=
    cs="$(md5sum "$file" | cut -f 1 -d ' ')" || return 2
    if [ "$cs" == "$md5" ]; then
	echo "MD5 ok: $file , $md5"
	return 0
    else
	echo "MD5 ERROR file $file not ok | expected: '$md5' , found: '$cs'" 
	return 1
    fi    
}

download_master_pdf() {
    local base="$(basename "$MASTER_PDF_URL")"
    local wname=$MASTER_PDF_MD5.pdf
    echo "dowloading as $wname : $MASTER_PDF_URL"
    md5_is_ok $wname $MASTER_PDF_MD5
    if [ $? != 0 ]; then
	curl $MASTER_PDF_URL --output $base
	cp -av $base $wname	
	# check md5 again:
	md5_is_ok $wname $MASTER_PDF_MD5 || abort 4 "MD5 mismatch"
    fi
}


pdftk_cmd() {
    local odir="$1"
    local prefix=
    local ofile="$3"
    
    # Usa sed per sostituire due o più trattini con uno solo: (fix caller)
    prefix=$(echo "$2" | sed -r 's/-{2,}/-/g')
    
    local oo="${odir}/${prefix}${ofile}.pdf"
    # rete di sicurezza: il file deve stare sotto $OUTROOT/<livelli>/ e il
    # basename non deve iniziare con '-' (sintomo di livelli vuoti):
    [[ "$odir" == "${OUTROOT%/}"/?* && "$odir" != *//* ]] \
	|| abort 5 "directory di output non valida: '$odir'"
    [[ "${prefix}${ofile}" != -* ]] \
	|| abort 5 "nome di output non valido: '${prefix}${ofile}.pdf'"
    mkdir -p "$odir" || abort 5 "impossibile creare $odir"
    if [ -f "$oo" ]; then
	echo "exists, skipped: $oo"
    else
	# scrive su un file temporaneo e rinomina solo a successo, così un
	# pdftk fallito non lascia un estratto parziale che verrebbe poi saltato:
	local tmp="${oo}.tmp.$$"
	local -a pages
	read -r -a pages <<< "$newspec"
	printf 'pdftk %s cat %s output %s\n' "$(get_master_name)" "$newspec" "$tmp" >&2
	if ! pdftk "$(get_master_name)" cat "${pages[@]}" output "$tmp"; then
	    rm -f "$tmp"
	    abort 6 "aborted command pdftk"
	fi
	mv -f "$tmp" "$oo" || abort 6 "impossibile rinominare $tmp in $oo"
	echo generated: $oo
    fi
}

extract() {
    local spec=
    while [[ $# > 2 ]]; do
	spec+="$1 "
	shift
    done
    local ofile="$1"
    local extra="$2"

    # validazione: qualunque dato mancante interrompe l'esecuzione prima di
    # produrre file (evita estratti spuri come output//-01-I.pdf):
    [[ -n "${spec// /}" ]] \
	|| abort 5 "extract $ofile $extra: nessuna specifica di pagine"
    [[ -n "$ofile" && -n "$extra" ]] \
	|| abort 5 "extract: codice o descrizione vuoti ('$ofile' '$extra')"
    [[ "$ofile" != */* && "$extra" != */* ]] \
	|| abort 5 "extract: '/' non ammesso in codice/descrizione ('$ofile' '$extra')"
    [[ "${DELTA:-}" =~ ^-?[0-9]+$ ]] \
	|| abort 5 "extract $ofile $extra: DELTA non impostato o non numerico ('${DELTA:-}')"
    [[ "${THISLEVEL:-}" =~ ^[1-9][0-9]*$ ]] \
	|| abort 5 "extract $ofile $extra: THISLEVEL non impostato o non valido ('${THISLEVEL:-}'); manca il source del genitore?"

    export DELTA
    local newspec=$(echo "$spec" | perl -ne 's/([\d]+)/$1+$ENV{DELTA}/eog; s/_/ /og; print;')
    [[ -n "${newspec// /}" ]] \
	|| abort 5 "extract $ofile $extra: traduzione delle pagine fallita"
    local n=
    local var=
    local val=
    local str2=
    for n in $(seq 1 $THISLEVEL); do
	var="LEVEL$n"
	val="${!var:-}"
	[[ -n "$val" && "$val" != */* ]] \
	    || abort 5 "extract $ofile $extra: $var non impostato o non valido ('$val') con THISLEVEL=$THISLEVEL; manca il source del genitore?"
	str2+="$val/"
    done

    # npad currently not used any more:
    local npad=
    printf -v npad "%03d" "$N"
    
    let N+=1
    local odir="${OUTROOT%/}/${str2}"
    [[ $PREFIXMODE == PREFIX || $PREFIXMODE == BOTH ]] && pdftk_cmd "$odir" "${str2//\//-}-" "$ofile-$extra"
    [[ $PREFIXMODE == NOPREFIX || $PREFIXMODE == BOTH ]] && pdftk_cmd "$odir" ""  "$ofile-$extra"
    # Un solo testo esegetico, sempre con prefisso e nella radice del progetto.
    # Non toccare i file esistenti: altri processi ne curano il contenuto.
    local edir="$PEGASO_SCRIPT_DIR/eseg/${str2}"
    local eprefix
    eprefix=$(echo "${str2//\//-}-" | sed -r 's/-{2,}/-/g')
    local efile="${edir}${eprefix}${ofile}-${extra}.wa"
    mkdir -p "$edir" || abort 5 "impossibile creare $edir"
    if [[ ! -e "$efile" && ! -L "$efile" ]]; then
        touch "$efile" || abort 5 "impossibile creare $efile"
    fi
    # in modalità PREFIX il test precedente è falso: non deve diventare lo stato di uscita
    return 0
}

DIR="$1"
PREFIXMODE="$2"

# I percorsi espliciti esistenti mantengono la precedenza; altrimenti il ramo
# relativo viene cercato sotto la radice delle specifiche configurata.
if [[ "$DIR" != /* && ! -d "$DIR" ]]; then
    DIR="${SPECROOT%/}/$DIR"
fi

case "$PREFIXMODE" in
    PREFIX|NOPREFIX|BOTH)
    ;;
    *)
	abort 4 "invalid param 2: PREFIX or NOPREFIX"
	;;
esac

[[ ! -d $DIR ]] && echo "not a directory: $DIR" && exit 1

echo ======================================
echo $DIR
echo ======================================
echo "check commands:"
which curl || abort 1 "curl command not available; install"
which pdftk || abort 1 "curl command not available; install"
echo "ok"

source "$DIR/exec.sh" "$(dirname "$DIR")" || exit 3
